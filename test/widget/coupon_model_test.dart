import 'package:flutter_test/flutter_test.dart';

import '../helpers/test_fixtures.dart';

void main() {
  group('CouponModel.calculateDiscount — percentage', () {
    test('calculates percentage of qualifying amount', () {
      final coupon = TestFixtures.percentageCoupon(discountValue: 10);
      expect(coupon.calculateDiscount(10000), 1000);
    });

    test('caps at maxDiscountAmount when set', () {
      final coupon = TestFixtures.percentageCoupon(
        discountValue: 20,
        maxDiscountAmount: 1500,
      );
      // 20% of 20000 = 4000, capped at 1500
      expect(coupon.calculateDiscount(20000), 1500);
    });

    test('returns 0 when amount is below minOrderAmount', () {
      final coupon = TestFixtures.percentageCoupon(
        discountValue: 10,
        minOrderAmount: 5000,
      );
      expect(coupon.calculateDiscount(3000), 0);
    });
  });

  group('CouponModel.calculateDiscount — fixed', () {
    test('returns fixed discount value', () {
      final coupon = TestFixtures.fixedCoupon(discountValue: 500);
      expect(coupon.calculateDiscount(5000), 500);
    });

    test('caps at total amount when discount exceeds it', () {
      final coupon = TestFixtures.fixedCoupon(discountValue: 9999);
      expect(coupon.calculateDiscount(1000), 1000);
    });
  });

  group('CouponModel.qualifyingSubtotal', () {
    test('returns full subtotal when no restrictions', () {
      final coupon = TestFixtures.percentageCoupon();
      final items = [
        TestFixtures.cartItem(price: 2000, quantity: 2),
        TestFixtures.cartItem(productId: 'p2', price: 1000, quantity: 3),
      ];
      expect(coupon.qualifyingSubtotal(items), 7000);
    });

    test('filters by shopUserId when applicableShopId is set', () {
      final coupon = TestFixtures.percentageCoupon(applicableShopId: 'shop-A');
      final items = [
        TestFixtures.cartItem(price: 2000, quantity: 1, shopUserId: 'shop-A'),
        TestFixtures.cartItem(productId: 'p2', price: 3000, quantity: 1, shopUserId: 'shop-B'),
      ];
      // Only shop-A item qualifies
      expect(coupon.qualifyingSubtotal(items), 2000);
    });

    test('filters by productId when applicableProductIds is set', () {
      final coupon = TestFixtures.percentageCoupon(applicableProductIds: ['prod-1']);
      final items = [
        TestFixtures.cartItem(productId: 'prod-1', price: 1000, quantity: 2),
        TestFixtures.cartItem(productId: 'prod-2', price: 500, quantity: 4),
      ];
      expect(coupon.qualifyingSubtotal(items), 2000);
    });

    test('filters by categoryId when applicableCategoryIds is set', () {
      final coupon = TestFixtures.percentageCoupon(applicableCategoryIds: ['cat-electronics']);
      final items = [
        TestFixtures.cartItem(price: 5000, quantity: 1, categoryId: 'cat-electronics'),
        TestFixtures.cartItem(productId: 'p2', price: 2000, quantity: 1, categoryId: 'cat-clothing'),
      ];
      expect(coupon.qualifyingSubtotal(items), 5000);
    });

    test('returns 0 when no items match restriction', () {
      final coupon = TestFixtures.percentageCoupon(applicableShopId: 'shop-X');
      final items = [
        TestFixtures.cartItem(shopUserId: 'shop-Y'),
      ];
      expect(coupon.qualifyingSubtotal(items), 0);
    });
  });
}
