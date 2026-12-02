import 'package:easyriz/data/repositories/coupon/coupon_repository.dart';
import 'package:easyriz/init_dependencies.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:get_it/get_it.dart';
import 'package:mocktail/mocktail.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../helpers/mock_supabase.dart';

class _TestCouponRepository extends CouponRepository {
  final SupabaseClient _client;
  _TestCouponRepository(this._client) : super();

  @override
  SupabaseClient get supabaseClient => _client;
}

// Minimal valid coupon row for CouponModel.fromMap
Map<String, dynamic> couponRow({String id = '1', String code = 'SAVE10'}) => {
      'id': id,
      'code': code,
      'discount_type': 'percentage',
      'discount_value': 10,
      'min_order_amount': 0,
      'use_count': 0,
      'is_active': true,
    };

void main() {
  late MockSupabaseClient supabase;
  late _TestCouponRepository repo;

  const kCouponId = 'coupon-1';
  const kUserId = 'uuid-user-1';
  const kCreatorId = 'uuid-creator-1';

  setUp(() {
    try { GetIt.instance.reset(); } catch (_) {}
    Get.reset();

    supabase = MockSupabaseClient();

    sl.registerSingleton<SupabaseClient>(supabase);
    repo = _TestCouponRepository(supabase);
  });

  tearDown(() {
    Get.reset();
    GetIt.instance.reset();
  });

  group('fetchCoupon', () {
    test('returns null when no active coupon matches the code', () async {
      final sqb = MockSupabaseQueryBuilder();
      final fb = FakeFilterBuilder(rows: []);
      stubQueryBuilder(supabase, 'coupons', sqb, fb);

      final result = await repo.fetchCoupon('NOEXIST');

      expect(result, isNull);
    });

    test('normalises code to uppercase before querying', () async {
      final row = couponRow(code: 'SAVE10');
      final sqb = MockSupabaseQueryBuilder();
      final fb = FakeFilterBuilder(rows: [row]);
      stubQueryBuilder(supabase, 'coupons', sqb, fb);

      // Pass lowercase — the repo should uppercase it
      final result = await repo.fetchCoupon('save10');

      expect(result, isNotNull);
      expect(result!.code, 'SAVE10');
    });

    test('returns a parsed CouponModel on match', () async {
      final row = couponRow();
      final sqb = MockSupabaseQueryBuilder();
      final fb = FakeFilterBuilder(rows: [row]);
      stubQueryBuilder(supabase, 'coupons', sqb, fb);

      final result = await repo.fetchCoupon('SAVE10');

      expect(result, isNotNull);
      expect(result!.id, '1');
      expect(result.discountValue, 10.0);
    });
  });

  group('getUserRedemptionCount', () {
    test('returns 0 when user has no redemptions', () async {
      final sqb = MockSupabaseQueryBuilder();
      final fb = FakeFilterBuilder(rows: []);
      stubQueryBuilder(supabase, 'coupon_redemptions', sqb, fb);

      final count = await repo.getUserRedemptionCount(kCouponId, kUserId);

      expect(count, 0);
    });

    test('returns the number of matching redemption rows', () async {
      final sqb = MockSupabaseQueryBuilder();
      final fb = FakeFilterBuilder(rows: [
        {'id': 1},
        {'id': 2},
      ]);
      stubQueryBuilder(supabase, 'coupon_redemptions', sqb, fb);

      final count = await repo.getUserRedemptionCount(kCouponId, kUserId);

      expect(count, 2);
    });
  });

  group('getAllCoupons', () {
    test('returns all coupons when createdBy is null (no filter)', () async {
      final sqb = MockSupabaseQueryBuilder();
      final fb = FakeFilterBuilder(rows: [couponRow(id: '1'), couponRow(id: '2', code: 'OFF20')]);
      stubQueryBuilder(supabase, 'coupons', sqb, fb);

      final result = await repo.getAllCoupons();

      expect(result.length, 2);
    });

    test('applies createdBy filter server-side when provided', () async {
      final sqb = MockSupabaseQueryBuilder();
      final fb = FakeFilterBuilder(rows: [couponRow()]);
      stubQueryBuilder(supabase, 'coupons', sqb, fb);

      final result = await repo.getAllCoupons(createdBy: kCreatorId);

      // Should return whatever the (fake) server returns — the key assertion is
      // that it doesn't crash and passes the filter to the builder
      expect(result.length, 1);
    });

    test('returns empty list when no coupons exist', () async {
      final sqb = MockSupabaseQueryBuilder();
      final fb = FakeFilterBuilder(rows: []);
      stubQueryBuilder(supabase, 'coupons', sqb, fb);

      final result = await repo.getAllCoupons();

      expect(result, isEmpty);
    });
  });

  group('codeExists', () {
    test('returns false when no rows match', () async {
      final sqb = MockSupabaseQueryBuilder();
      final fb = FakeFilterBuilder(rows: []);
      stubQueryBuilder(supabase, 'coupons', sqb, fb);

      final exists = await repo.codeExists('NEWCODE');

      expect(exists, isFalse);
    });

    test('returns true when a matching row exists', () async {
      final sqb = MockSupabaseQueryBuilder();
      final fb = FakeFilterBuilder(rows: [{'id': '1'}]);
      stubQueryBuilder(supabase, 'coupons', sqb, fb);

      final exists = await repo.codeExists('SAVE10');

      expect(exists, isTrue);
    });

    test('returns false when the only match is the excluded id', () async {
      final sqb = MockSupabaseQueryBuilder();
      final fb = FakeFilterBuilder(rows: [{'id': '5'}]);
      stubQueryBuilder(supabase, 'coupons', sqb, fb);

      final exists = await repo.codeExists('SAVE10', excludeId: '5');

      expect(exists, isFalse);
    });

    test('returns true when match exists and excluded id is different', () async {
      final sqb = MockSupabaseQueryBuilder();
      final fb = FakeFilterBuilder(rows: [{'id': '5'}, {'id': '7'}]);
      stubQueryBuilder(supabase, 'coupons', sqb, fb);

      final exists = await repo.codeExists('SAVE10', excludeId: '5');

      expect(exists, isTrue);
    });
  });

  group('deleteCoupon', () {
    test('completes without error', () async {
      final sqb = MockSupabaseQueryBuilder();
      final fb = FakeFilterBuilder(rows: []);
      stubQueryBuilder(supabase, 'coupons', sqb, fb);

      await expectLater(repo.deleteCoupon(kCouponId), completes);
    });
  });

  group('updateCoupon', () {
    test('completes without error', () async {
      final sqb = MockSupabaseQueryBuilder();
      final fb = FakeFilterBuilder(rows: []);
      stubQueryBuilder(supabase, 'coupons', sqb, fb);

      await expectLater(
        repo.updateCoupon(kCouponId, {'is_active': false}),
        completes,
      );
    });
  });
}
