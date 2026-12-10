import 'package:easyriz/data/repositories/coupon/coupon_repository.dart';
import 'package:easyriz/features/frontshop/controllers/checkout_controller.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../helpers/mock_supabase.dart';
import '../../helpers/test_fixtures.dart';
import 'front_test_support.dart';

class MockCouponRepo extends Mock implements CouponRepository {}

void main() {
  late MockCouponRepo repo;
  late CheckoutController c;
  final items = [TestFixtures.cartItem(price: 2000, quantity: 2)]; // subtotal 4000

  setUp(() async {
    await setUpFront();
    repo = putMockRepo<CouponRepository>(MockCouponRepo()) as MockCouponRepo;
    c = CheckoutController();
    c.couponTextController.text = ' SAVE10 ';
  });

  tearDown(() async {
    c.couponTextController.dispose();
    await tearDownFront();
  });

  void stubCoupon(dynamic coupon) => when(() => repo.fetchCoupon('SAVE10')).thenAnswer((_) async => coupon);

  test('onInit defaults payment method to cash on delivery', () {
    c.onInit();
    expect(c.selectedPaymentMethod.value.name, 'Cash-on-Delivery');
  });

  test('empty code does nothing', () async {
    c.couponTextController.text = '  ';
    await c.applyCoupon(4000, items);
    verifyNever(() => repo.fetchCoupon(any()));
    expect(c.appliedCoupon.value, isNull);
  });

  test('valid coupon is applied with computed discount (trimmed code)', () async {
    stubCoupon(TestFixtures.percentageCoupon());
    await c.applyCoupon(4000, items);

    expect(c.appliedCoupon.value?.code, 'SAVE10');
    expect(c.discountAmount.value, 400);
    expect(c.couponError.value, '');
    expect(c.couponLoading.value, false);
  });

  test('unknown coupon sets error and clears previous discount', () async {
    c.discountAmount.value = 100;
    stubCoupon(null);
    await c.applyCoupon(4000, items);

    expect(c.couponError.value, contains('Invalid'));
    expect(c.discountAmount.value, 0);
    expect(c.appliedCoupon.value, isNull);
  });

  test('expired coupon is rejected', () async {
    stubCoupon(TestFixtures.percentageCoupon(expiresAt: DateTime.now().subtract(const Duration(days: 1))));
    await c.applyCoupon(4000, items);
    expect(c.couponError.value, contains('expired'));
    expect(c.appliedCoupon.value, isNull);
  });

  test('coupon at usage limit is rejected', () async {
    stubCoupon(TestFixtures.percentageCoupon(maxUses: 5, useCount: 5));
    await c.applyCoupon(4000, items);
    expect(c.couponError.value, contains('usage limit'));
  });

  test('coupon not applying to cart items is rejected', () async {
    stubCoupon(TestFixtures.percentageCoupon(applicableShopId: 'other-shop'));
    await c.applyCoupon(4000, items);
    expect(c.couponError.value, contains('does not apply'));
  });

  test('minimum qualifying order is enforced', () async {
    stubCoupon(TestFixtures.percentageCoupon(minOrderAmount: 10000));
    await c.applyCoupon(4000, items);
    expect(c.couponError.value, contains('Minimum qualifying order of 10000'));
  });

  group('per-user limit', () {
    setUp(() {
      final auth = MockGoTrueClient();
      final user = MockUser();
      when(() => frontSupabase.auth).thenReturn(auth);
      when(() => auth.currentUser).thenReturn(user);
      when(() => user.id).thenReturn('user-1');
      stubCoupon(TestFixtures.percentageCoupon(maxUsesPerUser: 1));
    });

    test('rejects when user already redeemed', () async {
      when(() => repo.getUserRedemptionCount('coupon-1', 'user-1')).thenAnswer((_) async => 1);
      await c.applyCoupon(4000, items);
      expect(c.couponError.value, contains('already used'));
      expect(c.appliedCoupon.value, isNull);
    });

    test('accepts when user has not redeemed', () async {
      when(() => repo.getUserRedemptionCount('coupon-1', 'user-1')).thenAnswer((_) async => 0);
      await c.applyCoupon(4000, items);
      expect(c.appliedCoupon.value, isNotNull);
    });
  });

  test('repository failure sets generic error and stops loading', () async {
    when(() => repo.fetchCoupon(any())).thenThrow(Exception('net'));
    await c.applyCoupon(4000, items);
    expect(c.couponError.value, contains('Could not validate'));
    expect(c.couponLoading.value, false);
  });

  test('removeCoupon resets all coupon state', () async {
    stubCoupon(TestFixtures.percentageCoupon());
    await c.applyCoupon(4000, items);

    c.removeCoupon();

    expect(c.appliedCoupon.value, isNull);
    expect(c.discountAmount.value, 0);
    expect(c.couponTextController.text, isEmpty);
  });
}
