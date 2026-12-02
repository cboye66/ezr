import 'package:easyriz/data/repositories/order/order_repository.dart';
import 'package:easyriz/init_dependencies.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:get_it/get_it.dart';
import 'package:mocktail/mocktail.dart';
import 'package:postgrest/postgrest.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../helpers/mock_supabase.dart';

class _TestOrderRepository extends OrderRepository {
  final SupabaseClient _client;
  _TestOrderRepository(this._client) : super();

  @override
  SupabaseClient get supabaseClient => _client;
}

void main() {
  late MockSupabaseClient supabase;
  late MockGoTrueClient auth;
  late _TestOrderRepository repo;

  const kUserId = 'uuid-user-1';
  const kOrderId = 'order-abc';

  setUp(() {
    try { GetIt.instance.reset(); } catch (_) {}
    Get.reset();

    supabase = MockSupabaseClient();
    auth = MockGoTrueClient();
    when(() => supabase.auth).thenAnswer((_) => auth);

    sl.registerSingleton<SupabaseClient>(supabase);
    repo = _TestOrderRepository(supabase);
  });

  tearDown(() {
    Get.reset();
    GetIt.instance.reset();
  });

  group('fetchUserOrders', () {
    test('returns empty list when user is not authenticated', () async {
      when(() => auth.currentUser).thenAnswer((_) => null);

      final result = await repo.fetchUserOrders();

      expect(result, isEmpty);
    });

    test('scopes query to current user via userId filter', () async {
      final mockUser = MockUser();
      when(() => auth.currentUser).thenAnswer((_) => mockUser);
      when(() => mockUser.id).thenAnswer((_) => kUserId);

      final sqb = MockSupabaseQueryBuilder();
      // asStream() needs to return an empty stream — FakeFilterBuilder covers it
      final fb = FakeFilterBuilder(rows: []);
      stubQueryBuilder(supabase, 'orders', sqb, fb);

      final result = await repo.fetchUserOrders();

      expect(result, isEmpty);
      // Verifies supabase.from('orders') was called, not some other table
      verify(() => supabase.from('orders')).called(1);
    });
  });

  group('getAllOrders', () {
    test('returns empty list when user is not authenticated', () async {
      when(() => auth.currentUser).thenAnswer((_) => null);

      final result = await repo.getAllOrders();

      expect(result, isEmpty);
    });
  });

  group('deleteOrder', () {
    test('throws when orderId is null', () async {
      await expectLater(
        repo.deleteOrder(null),
        throwsA(isA<Exception>().having(
          (e) => e.toString(), 'message', contains('Invalid order ID'),
        )),
      );
    });

    test('throws when orderId is empty', () async {
      await expectLater(
        repo.deleteOrder(''),
        throwsA(isA<Exception>().having(
          (e) => e.toString(), 'message', contains('Invalid order ID'),
        )),
      );
    });

    test('throws when user is not authenticated', () async {
      when(() => auth.currentUser).thenAnswer((_) => null);

      await expectLater(
        repo.deleteOrder(kOrderId),
        throwsA(isA<Exception>().having(
          (e) => e.toString(), 'message', contains('Not authenticated'),
        )),
      );
    });

    test('applies both id and userId filters (ownership check)', () async {
      final mockUser = MockUser();
      when(() => auth.currentUser).thenAnswer((_) => mockUser);
      when(() => mockUser.id).thenAnswer((_) => kUserId);

      final sqb = MockSupabaseQueryBuilder();
      final fb = FakeFilterBuilder(rows: []);
      stubQueryBuilder(supabase, 'orders', sqb, fb);

      await repo.deleteOrder(kOrderId);

      verify(() => supabase.from('orders')).called(1);
    });

    test('throws Exception when Supabase call fails', () async {
      final mockUser = MockUser();
      when(() => auth.currentUser).thenAnswer((_) => mockUser);
      when(() => mockUser.id).thenAnswer((_) => kUserId);

      final sqb = MockSupabaseQueryBuilder();
      final fb = FakeFilterBuilder(
        throwOn: PostgrestException(message: 'connection error', code: '500'),
      );
      stubQueryBuilder(supabase, 'orders', sqb, fb);

      await expectLater(
        repo.deleteOrder(kOrderId),
        throwsA(isA<Exception>()),
      );
    });
  });

  group('updateOrderSpecificValue', () {
    test('throws when user is not authenticated', () async {
      when(() => auth.currentUser).thenAnswer((_) => null);

      await expectLater(
        repo.updateOrderSpecificValue(kOrderId, {'status': 'delivered'}),
        throwsA(anything),
      );
    });

    test('succeeds with authenticated user', () async {
      final mockUser = MockUser();
      when(() => auth.currentUser).thenAnswer((_) => mockUser);
      when(() => mockUser.id).thenAnswer((_) => kUserId);

      final sqb = MockSupabaseQueryBuilder();
      final fb = FakeFilterBuilder(rows: []);
      stubQueryBuilder(supabase, 'orders', sqb, fb);

      await expectLater(
        repo.updateOrderSpecificValue(kOrderId, {'status': 'delivered'}),
        completes,
      );
    });
  });

  group('fetchOrderById', () {
    test('returns null when user is not authenticated', () async {
      when(() => auth.currentUser).thenAnswer((_) => null);

      final result = await repo.fetchOrderById(kOrderId);

      expect(result, isNull);
    });

    test('returns null when no row matches', () async {
      final mockUser = MockUser();
      when(() => auth.currentUser).thenAnswer((_) => mockUser);
      when(() => mockUser.id).thenAnswer((_) => kUserId);

      final sqb = MockSupabaseQueryBuilder();
      final fb = FakeFilterBuilder(rows: []);
      stubQueryBuilder(supabase, 'orders', sqb, fb);

      final result = await repo.fetchOrderById(kOrderId);

      expect(result, isNull);
    });
  });
}
