import 'package:easyriz/data/repositories/product/product_repository.dart';
import 'package:easyriz/data/repositories/review/review_repository.dart';
import 'package:easyriz/features/frontshop/controllers/review_controller.dart';
import 'package:easyriz/features/frontshop/models/review_model.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:mocktail/mocktail.dart';

import 'personal_support.dart';

class MockReviewRepo extends GetxController with Mock implements ReviewRepository {}

class MockProductRepo extends GetxController with Mock implements ProductRepository {}

ReviewModel review(int rating, {String? id, String productId = 'p1'}) =>
    ReviewModel(id: id, productId: productId, userId: 'u', orderId: 'o', rating: rating);

void main() {
  late MockReviewRepo repo;
  late MockProductRepo productRepo;
  late ReviewController controller;

  setUpAll(() => registerFallbackValue(review(1)));

  setUp(() async {
    await setUpPersonalDeps();
    repo = putRepo<ReviewRepository>(MockReviewRepo()) as MockReviewRepo;
    productRepo = putRepo<ProductRepository>(MockProductRepo()) as MockProductRepo;
    controller = ReviewController();
  });

  tearDown(tearDownPersonalDeps);

  group('derived stats', () {
    test('empty list yields zero average and zero breakdown', () {
      expect(controller.averageRating, 0);
      expect(controller.ratingBreakdown.values.every((v) => v == 0), isTrue);
      expect(controller.ratingBreakdown.keys, [1, 2, 3, 4, 5]);
    });

    test('average and breakdown reflect loaded reviews', () {
      controller.reviews.assignAll([review(5), review(5), review(3), review(2)]);
      expect(controller.averageRating, 3.75);
      expect(controller.ratingBreakdown[5], 0.5);
      expect(controller.ratingBreakdown[3], 0.25);
      expect(controller.ratingBreakdown[4], 0);
    });
  });

  group('loading', () {
    test('loadReviews stores results and resets isLoading', () async {
      when(() => repo.fetchReviews('p1')).thenAnswer((_) async => [review(4)]);
      await controller.loadReviews('p1');
      expect(controller.reviews.length, 1);
      expect(controller.isLoading.value, isFalse);
    });

    test('loadReviews swallows errors and clears the list', () async {
      controller.reviews.add(review(1));
      when(() => repo.fetchReviews(any())).thenThrow(Exception('boom'));
      await controller.loadReviews('p1');
      expect(controller.reviews, isEmpty);
      expect(controller.isLoading.value, isFalse);
    });

    test('loadShopReviews uses the shop endpoint and handles errors', () async {
      when(() => repo.fetchReviewsForShop('Shop')).thenAnswer((_) async => [review(2), review(4)]);
      await controller.loadShopReviews('Shop');
      expect(controller.averageRating, 3);

      when(() => repo.fetchReviewsForShop('Shop')).thenThrow(Exception('x'));
      await controller.loadShopReviews('Shop');
      expect(controller.reviews, isEmpty);
    });

    test('checkHasPurchased copies the repository answer', () async {
      when(() => repo.hasPurchased('p1')).thenAnswer((_) async => true);
      await controller.checkHasPurchased('p1');
      expect(controller.hasPurchasedProduct.value, isTrue);
    });
  });

  group('submitReview / submitReply', () {
    Future<void> pumpApp(WidgetTester tester) => tester.pumpWidget(GetMaterialApp(
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: AppLocalizations.supportedLocales,
          home: const Scaffold(),
        ));

    testWidgets('submitReview trims comment, reloads and updates product aggregates', (tester) async {
      await pumpApp(tester);
      when(() => repo.submitReview(any())).thenAnswer((_) async {});
      when(() => repo.fetchReviews('p1')).thenAnswer((_) async => [review(4), review(5)]);
      when(() => productRepo.updateProductSpecificValue(any(), any())).thenAnswer((_) async {});

      await controller.submitReview(productId: 'p1', orderId: 'o1', rating: 5, comment: '   ');
      await tester.pump(const Duration(seconds: 5));

      final sent = verify(() => repo.submitReview(captureAny())).captured.single as ReviewModel;
      expect(sent.comment, isNull);
      expect(sent.rating, 5);
      verify(() => productRepo.updateProductSpecificValue('p1', {'averageRating': 4.5, 'reviewCount': 2})).called(1);
      expect(controller.isSubmitting.value, isFalse);
    });

    testWidgets('submitReview failure does not touch the product and resets isSubmitting', (tester) async {
      await pumpApp(tester);
      when(() => repo.submitReview(any())).thenThrow(Exception('rls'));

      await controller.submitReview(productId: 'p1', orderId: 'o1', rating: 3, comment: 'ok');
      await tester.pump(const Duration(seconds: 5));

      verifyNever(() => productRepo.updateProductSpecificValue(any(), any()));
      expect(controller.isSubmitting.value, isFalse);
    });

    testWidgets('submitReply reloads reviews of the replied review product', (tester) async {
      await pumpApp(tester);
      controller.reviews.assignAll([review(4, id: 'r1', productId: 'pX')]);
      when(() => repo.submitReply(reviewId: 'r1', replyText: 'thanks', replyBy: 'Shop')).thenAnswer((_) async {});
      when(() => repo.fetchReviews('pX')).thenAnswer((_) async => [review(4, id: 'r1', productId: 'pX')]);

      await controller.submitReply(reviewId: 'r1', replyText: 'thanks', replyBy: 'Shop');
      await tester.pump(const Duration(seconds: 5));

      verify(() => repo.fetchReviews('pX')).called(1);
    });
  });
}
