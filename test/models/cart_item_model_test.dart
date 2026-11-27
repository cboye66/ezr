import 'package:easyriz/features/shop/models/orders/cart_item_model.dart';
import 'package:easyriz/utils/constants/currencies.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('CartItemModel', () {
    final item = CartItemModel(
      productId: 'p1',
      title: 'T-Shirt',
      quantity: 3,
      price: 2500.0,
      image: 'https://example.com/img.png',
      brandName: 'Nike',
      businessName: 'SportShop',
      variationId: 'v1',
      selectedVariation: {'Color': 'Red', 'Size': 'M'},
      currency: 'FCFA',
    );

    test('totalAmount is price * quantity formatted as integer string', () {
      expect(item.totalAmount, '7500');
    });

    test('empty() creates item with empty productId and zero quantity', () {
      final empty = CartItemModel.empty();
      expect(empty.productId, '');
      expect(empty.quantity, 0);
    });

    group('toJson / fromSnapshot round-trip', () {
      test('restores all fields', () {
        final json = item.toJson();
        final restored = CartItemModel.fromSnapshot(json);
        expect(restored.productId, item.productId);
        expect(restored.title, item.title);
        expect(restored.quantity, item.quantity);
        expect(restored.price, item.price);
        expect(restored.image, item.image);
        expect(restored.brandName, item.brandName);
        expect(restored.businessName, item.businessName);
        expect(restored.variationId, item.variationId);
        expect(restored.currency, item.currency);
        expect(restored.selectedVariation, item.selectedVariation);
      });

      test('defaults currency to FCFA when missing from snapshot', () {
        final json = item.toJson()..remove('currency');
        final restored = CartItemModel.fromSnapshot(json);
        expect(restored.currency, EasyRCurrencies.defaultCurrency);
      });

      test('handles null selectedVariation', () {
        final itemNoVariation = CartItemModel(
          productId: 'p2',
          title: 'Hat',
          quantity: 1,
          price: 500.0,
        );
        final json = itemNoVariation.toJson();
        final restored = CartItemModel.fromSnapshot(json);
        expect(restored.selectedVariation, isNull);
      });
    });

    test('totalAmount for zero price is "0"', () {
      final free = CartItemModel(productId: 'x', title: 'Free', quantity: 5, price: 0.0);
      expect(free.totalAmount, '0');
    });

    test('quantity mutation is reflected in totalAmount', () {
      final mutable = CartItemModel(productId: 'x', title: 'Item', quantity: 1, price: 100.0);
      mutable.quantity = 4;
      expect(mutable.totalAmount, '400');
    });
  });
}
