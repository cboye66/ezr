import 'package:easyriz/features/frontshop/controllers/product_controller.dart';
import 'package:easyriz/features/shop/models/products/product_model.dart';
import 'package:easyriz/features/shop/models/products/product_variation_model.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/test_bootstrap.dart';
import '../helpers/test_fixtures.dart';

// Minimal subclass that skips onInit network calls so we only test pure logic.
class _TestProductController extends FrontProductController {
  @override
  void onInit() {
    super.onInit();
  }
}

void main() {
  late _TestProductController controller;

  setUp(() {
    setupTestDependencies();
    controller = _TestProductController();
  });

  tearDown(tearDownTestDependencies);

  group('getProductPrice — single product', () {
    test('returns sale price when set', () {
      final product = TestFixtures.simpleProduct(price: 5000, salePrice: 3500);
      expect(controller.getProductPrice(product), '3500.0');
    });

    test('returns regular price when sale price is zero', () {
      final product = TestFixtures.simpleProduct(price: 5000, salePrice: 0);
      expect(controller.getProductPrice(product), '5000.0');
    });
  });

  group('getProductPrice — variable product', () {
    ProductModel _variableProduct(List<({double price, double salePrice})> specs) {
      final variations = specs.asMap().entries.map((e) => ProductVariationModel(
        id: 'var-${e.key}',
        stock: 5,
        price: e.value.price,
        salePrice: e.value.salePrice,
        attributeValues: {'Size': 'S${e.key}'},
        image: '',
        sku: '',
        description: '',
      )).toList();

      return ProductModel(
        id: 'var-prod',
        title: 'Variable Product',
        price: 0,
        stock: 0,
        thumbnail: '',
        productType: ProductType.variable.toString(),
        userId: 'u1',
        productVariations: variations,
      );
    }

    test('returns single value when all variations have the same price', () {
      final product = _variableProduct([
        (price: 3000, salePrice: 0),
        (price: 3000, salePrice: 0),
      ]);
      expect(controller.getProductPrice(product), '3000.0');
    });

    test('returns a range when variations have different prices', () {
      final product = _variableProduct([
        (price: 2000, salePrice: 0),
        (price: 5000, salePrice: 0),
      ]);
      expect(controller.getProductPrice(product), '2000.0 - 5000.0');
    });

    test('uses sale price over regular price for range', () {
      final product = _variableProduct([
        (price: 5000, salePrice: 3000),
        (price: 8000, salePrice: 6000),
      ]);
      expect(controller.getProductPrice(product), '3000.0 - 6000.0');
    });
  });

  group('calculateSalePercentage', () {
    test('calculates correct percentage', () {
      expect(controller.calculateSalePercentage(10000, 7500), '25');
    });

    test('returns null when sale price is zero', () {
      expect(controller.calculateSalePercentage(5000, 0), isNull);
    });

    test('returns null when sale price exceeds original', () {
      expect(controller.calculateSalePercentage(5000, 6000), isNull);
    });

    test('returns null when original price is zero', () {
      expect(controller.calculateSalePercentage(0, 0), isNull);
    });
  });

  group('getProductStockStatus', () {
    test('returns In Stock when stock > 0', () {
      expect(controller.getProductStockStatus(5), 'In Stock');
    });

    test('returns Out of Stock when stock is 0', () {
      expect(controller.getProductStockStatus(0), 'Out of Stock');
    });
  });
}
