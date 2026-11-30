import 'package:easyriz/features/shop/models/products/product_model.dart';
import 'package:easyriz/features/shop/models/products/product_variation_model.dart';
import 'package:easyriz/features/shop/utils/product_stock.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:flutter_test/flutter_test.dart';

ProductModel _single({required int stock}) => ProductModel(
      stock: stock,
      price: 1000.0,
      title: 'Test',
      userId: 'u1',
      thumbnail: '',
      productType: ProductType.single.toString(),
      productVariations: [],
    );

ProductModel _variable({required List<int> variationStocks}) => ProductModel(
      stock: 0,
      price: 1000.0,
      title: 'Test Variable',
      userId: 'u1',
      thumbnail: '',
      productType: ProductType.variable.toString(),
      productVariations: variationStocks
          .map((s) => ProductVariationModel(
                id: 'v${s}',
                stock: s,
                soldQuantity: 0,
                attributeValues: {},
              ))
          .toList(),
    );

void main() {
  group('productTotalStock — single product', () {
    test('returns stock directly', () {
      expect(productTotalStock(_single(stock: 10)), 10);
    });

    test('zero stock returns 0', () {
      expect(productTotalStock(_single(stock: 0)), 0);
    });
  });

  group('productTotalStock — variable product', () {
    test('sums variation stocks', () {
      expect(productTotalStock(_variable(variationStocks: [3, 7, 2])), 12);
    });

    test('all zero variations returns 0', () {
      expect(productTotalStock(_variable(variationStocks: [0, 0])), 0);
    });

    test('single variation uses that stock', () {
      expect(productTotalStock(_variable(variationStocks: [4])), 4);
    });
  });

  group('productIsLowStock', () {
    test('stock exactly at threshold is low stock', () {
      expect(productIsLowStock(_single(stock: kLowStockThreshold)), isTrue);
    });

    test('stock below threshold is low stock', () {
      expect(productIsLowStock(_single(stock: 1)), isTrue);
    });

    test('stock above threshold is NOT low stock', () {
      expect(productIsLowStock(_single(stock: kLowStockThreshold + 1)), isFalse);
    });

    test('zero stock is NOT low stock (out of stock, not low)', () {
      expect(productIsLowStock(_single(stock: 0)), isFalse);
    });

    test('variable product: sum below threshold is low stock', () {
      expect(productIsLowStock(_variable(variationStocks: [1, 2])), isTrue);
    });

    test('variable product: sum above threshold is not low stock', () {
      expect(productIsLowStock(_variable(variationStocks: [3, 4])), isFalse);
    });

    test('variable product: all zero is not low stock', () {
      expect(productIsLowStock(_variable(variationStocks: [0, 0])), isFalse);
    });
  });

  group('kLowStockThreshold constant', () {
    test('is 5', () => expect(kLowStockThreshold, 5));
  });
}
