import 'package:easyriz/features/frontshop/utils/cart_totals.dart';
import 'package:easyriz/features/shop/models/orders/cart_item_model.dart';
import 'package:flutter_test/flutter_test.dart';

CartItemModel _item({required double price, required int quantity}) =>
    CartItemModel(
      productId: 'p1',
      title: 'Test',
      quantity: quantity,
      price: price,
    );

void main() {
  group('computeCartTotals', () {
    test('empty list returns zeroes', () {
      final result = computeCartTotals([]);
      expect(result.totalPrice, 0.0);
      expect(result.totalItems, 0);
    });

    test('single item with quantity 1', () {
      final result = computeCartTotals([_item(price: 10.0, quantity: 1)]);
      expect(result.totalPrice, 10.0);
      expect(result.totalItems, 1);
    });

    test('single item with quantity > 1', () {
      final result = computeCartTotals([_item(price: 5.0, quantity: 3)]);
      expect(result.totalPrice, 15.0);
      expect(result.totalItems, 3);
    });

    test('multiple items accumulate correctly', () {
      final items = [
        _item(price: 10.0, quantity: 2), // 20
        _item(price: 5.0, quantity: 4),  // 20
        _item(price: 1.5, quantity: 1),  // 1.5
      ];
      final result = computeCartTotals(items);
      expect(result.totalPrice, closeTo(41.5, 0.001));
      expect(result.totalItems, 7);
    });

    test('item with price 0 contributes to item count but not price', () {
      final result = computeCartTotals([_item(price: 0.0, quantity: 2)]);
      expect(result.totalPrice, 0.0);
      expect(result.totalItems, 2);
    });
  });
}
