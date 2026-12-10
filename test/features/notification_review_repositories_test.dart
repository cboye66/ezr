import 'package:easyriz/data/repositories/notification/notification_repository.dart';
import 'package:easyriz/data/repositories/review/review_repository.dart';
import 'package:easyriz/features/frontshop/models/review_model.dart';
import 'package:easyriz/init_dependencies.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:get_it/get_it.dart';
import 'package:mocktail/mocktail.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../helpers/mock_supabase.dart';

void main() {
  late MockSupabaseClient supabase;
  late MockSupabaseQueryBuilder lastSqb;

  setUp(() async {
    Get.reset();
    await GetIt.instance.reset();
    supabase = MockSupabaseClient();
    sl.registerSingleton<SupabaseClient>(supabase);
  });

  tearDown(() async {
    Get.reset();
    await GetIt.instance.reset();
  });

  void stubTable(String table, {List<Map<String, dynamic>> rows = const [], Object? throwOn}) {
    final fb = FakeFilterBuilder(rows: rows, throwOn: throwOn);
    lastSqb = MockSupabaseQueryBuilder();
    stubQueryBuilder(supabase, table, lastSqb, fb);
    when(() => lastSqb.upsert(any(), onConflict: any(named: 'onConflict'))).thenAnswer((_) => fb);
  }

  void stubUser(String? id) {
    final auth = MockGoTrueClient();
    when(() => supabase.auth).thenReturn(auth);
    if (id == null) {
      when(() => auth.currentUser).thenReturn(null);
    } else {
      final user = MockUser();
      when(() => user.id).thenReturn(id);
      when(() => auth.currentUser).thenReturn(user);
    }
  }

  group('NotificationRepository', () {
    test('fetchNotifications maps rows', () async {
      stubTable('notifications', rows: [
        {'id': 1, 'user_id': 'u', 'title': 'Hi', 'body': 'B', 'read': true, 'type': 'order'},
        {'id': 2, 'user_id': 'u'},
      ]);
      final list = await NotificationRepository().fetchNotifications('u');
      expect(list.length, 2);
      expect(list.first.isRead, isTrue);
      expect(list.last.title, '');
    });

    test('fetchNotifications returns [] on error', () async {
      stubTable('notifications', throwOn: Exception('x'));
      expect(await NotificationRepository().fetchNotifications('u'), isEmpty);
    });

    test('saveDeviceToken upserts with conflict key', () async {
      stubTable('device_tokens');
      await NotificationRepository().saveDeviceToken('u', 'tok', 'ios');
      verify(() => lastSqb.upsert(
          {'user_id': 'u', 'token': 'tok', 'platform': 'ios'},
          onConflict: 'user_id,token')).called(1);
    });

    test('write operations swallow errors', () async {
      final repo = NotificationRepository();
      stubTable('device_tokens', throwOn: Exception('x'));
      await repo.saveDeviceToken('u', 't', 'android');
      stubTable('device_tokens', throwOn: Exception('x'));
      await repo.removeDeviceToken('u', 't');
      stubTable('notifications', throwOn: Exception('x'));
      await repo.markAllRead('u');
      stubTable('notifications', throwOn: Exception('x'));
      await repo.clearAll('u');
    });

    test('markAllRead / clearAll / removeDeviceToken hit correct tables', () async {
      stubTable('notifications');
      stubTable('device_tokens');
      final repo = NotificationRepository();
      await repo.markAllRead('u');
      await repo.clearAll('u');
      await repo.removeDeviceToken('u', 't');
      verify(() => supabase.from('notifications')).called(2);
      verify(() => supabase.from('device_tokens')).called(1);
    });
  });

  group('ReviewRepository', () {
    final reviewRow = {
      'id': 1,
      'productId': 'p1',
      'userId': 'u1',
      'orderId': 'o1',
      'rating': 4,
      'comment': 'nice',
    };

    test('fetchReviews returns [] when no rows', () async {
      stubTable('reviews');
      expect(await ReviewRepository().fetchReviews('p1'), isEmpty);
    });

    test('fetchReviews joins reviewer profile', () async {
      stubTable('reviews', rows: [reviewRow]);
      stubTable('profiles', rows: [
        {'userId': 'u1', 'username': 'alice', 'profileImage': 'img'}
      ]);
      final reviews = await ReviewRepository().fetchReviews('p1');
      expect(reviews.single.username, 'alice');
      expect(reviews.single.rating, 4);
    });

    test('fetchReviews wraps errors', () async {
      stubTable('reviews', throwOn: Exception('x'));
      expect(ReviewRepository().fetchReviews('p1'), throwsException);
    });

    test('hasPurchased false when signed out', () async {
      stubUser(null);
      expect(await ReviewRepository().hasPurchased('p1'), isFalse);
    });

    test('hasPurchased detects product inside JSON-encoded items', () async {
      stubUser('u1');
      stubTable('orders', rows: [
        {
          'id': 10,
          'items': ['{"productId":"p1","quantity":1}']
        }
      ]);
      final repo = ReviewRepository();
      expect(await repo.hasPurchased('p1'), isTrue);
      expect(await repo.hasPurchased('other'), isFalse);
    });

    test('purchasedOrderIds lists matching orders', () async {
      stubUser('u1');
      stubTable('orders', rows: [
        {'id': 10, 'items': ['{"productId":"p1"}']},
        {'id': 11, 'items': ['{"productId":"p2"}']},
      ]);
      expect(await ReviewRepository().purchasedOrderIds('p1'), ['10']);
    });

    test('purchasedOrderIds empty when signed out', () async {
      stubUser(null);
      expect(await ReviewRepository().purchasedOrderIds('p1'), isEmpty);
    });

    test('hasReviewed reflects row presence and signed-out state', () async {
      stubUser('u1');
      stubTable('reviews', rows: [{'id': 1}]);
      expect(await ReviewRepository().hasReviewed('p1', 'o1'), isTrue);
      stubTable('reviews');
      expect(await ReviewRepository().hasReviewed('p1', 'o1'), isFalse);
      stubUser(null);
      expect(await ReviewRepository().hasReviewed('p1', 'o1'), isFalse);
    });

    test('submitReview / submitReply succeed and wrap errors', () async {
      stubTable('reviews');
      final repo = ReviewRepository();
      final review = ReviewModel(productId: 'p', userId: 'u', orderId: 'o', rating: 5);
      await repo.submitReview(review);
      await repo.submitReply(reviewId: '1', replyText: 'thx', replyBy: 'shop');

      stubTable('reviews', throwOn: Exception('x'));
      expect(repo.submitReview(review), throwsException);
      expect(repo.submitReply(reviewId: '1', replyText: 't', replyBy: 'b'), throwsException);
    });

    test('fetchReviewsForShop returns [] when shop has no products', () async {
      stubTable('products');
      expect(await ReviewRepository().fetchReviewsForShop('Shop'), isEmpty);
    });

    test('fetchReviewsForShop joins products, reviews and profiles', () async {
      stubTable('products', rows: [{'id': 'p1'}]);
      stubTable('reviews', rows: [reviewRow]);
      stubTable('profiles', rows: [{'userId': 'u1', 'username': 'alice'}]);
      final reviews = await ReviewRepository().fetchReviewsForShop('Shop');
      expect(reviews.single.username, 'alice');
    });
  });
}
