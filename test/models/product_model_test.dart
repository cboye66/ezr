import 'dart:convert';

import 'package:easyriz/features/shop/models/products/product_attribute_model.dart';
import 'package:easyriz/features/shop/models/products/product_model.dart';
import 'package:easyriz/features/shop/models/products/product_variation_model.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:flutter_test/flutter_test.dart';

/// Minimal Supabase-style snapshot for a single-type product.
Map<String, dynamic> _singleProductSnapshot({
  String id = 'prod-1',
  String title = 'Test Shirt',
  double price = 2500.0,
  int stock = 10,
  String productType = 'ProductType.single',
  String? currency,
}) {
  final attr = ProductAttributeModel(name: 'Color', values: ['Red', 'Blue']);
  // BrandModel.fromProductSnapshot does not handle null — always provide a map.
  final brandMap = {
    'id': 'b1',
    'userId': 'u1',
    'name': 'TestBrand',
    'image': '',
    'isFeatured': false,
    'productsCount': '0',
    'createdAt': null,
    'updatedAt': null,
  };
  return {
    'id': id,
    'title': title,
    'userId': 'u1',
    'sku': 'SKU-001',
    'price': price.toString(),
    'salePrice': '0.0',
    'stock': stock,
    'thumbnail': 'thumb.png',
    'isFeatured': true,
    'categoryId': 'cat-1',
    'productType': productType,
    'description': 'A test shirt',
    'images': ['img1.png', 'img2.png'],
    'brand': brandMap,
    'shop': null,
    'soldQuantity': 5,
    'createdAt': '2024-01-15T00:00:00.000',
    'updatedAt': '2024-06-01T00:00:00.000',
    'visibility': 'published',
    // Double-encoded as the real Supabase response has them
    'productAttributes': [jsonEncode(attr.toMap())],
    'productVariations': [],
    'currency': currency ?? 'FCFA',
    'averageRating': '4.5',
    'reviewCount': '12',
  };
}

/// Variable product snapshot with two variations.
Map<String, dynamic> _variableProductSnapshot() {
  final v1 = ProductVariationModel(
    id: 'v1',
    stock: 5,
    price: 3000.0,
    attributeValues: {'Color': 'Red', 'Size': 'M'},
  );
  final v2 = ProductVariationModel(
    id: 'v2',
    stock: 3,
    price: 3500.0,
    salePrice: 3200.0,
    attributeValues: {'Color': 'Blue', 'Size': 'L'},
  );
  final snap = _singleProductSnapshot(
    productType: 'ProductType.variable',
    stock: 0,
  );
  snap['productVariations'] = [
    jsonEncode(v1.toMap()),
    jsonEncode(v2.toMap()),
  ];
  return snap;
}

void main() {
  group('ProductModel.empty()', () {
    test('creates product with zero stock and empty strings', () {
      final p = ProductModel.empty();
      expect(p.stock, 0);
      expect(p.price, 0.0);
      expect(p.title, '');
      expect(p.userId, '');
    });

    test('defaults currency to FCFA', () {
      expect(ProductModel.empty().currency, 'FCFA');
    });
  });

  // ── fromSnapshot — single product ─────────────────────────────────────────

  group('ProductModel.fromSnapshot — single product', () {
    test('restores scalar fields', () {
      final p = ProductModel.fromSnapshot(_singleProductSnapshot());
      expect(p.id, 'prod-1');
      expect(p.title, 'Test Shirt');
      expect(p.price, 2500.0);
      expect(p.stock, 10);
      expect(p.userId, 'u1');
      expect(p.sku, 'SKU-001');
      expect(p.soldQuantity, 5);
      expect(p.isFeatured, isTrue);
      expect(p.description, 'A test shirt');
    });

    test('parses dates', () {
      final p = ProductModel.fromSnapshot(_singleProductSnapshot());
      expect(p.createdAt, DateTime(2024, 1, 15));
      expect(p.updatedAt, DateTime(2024, 6, 1));
    });

    test('parses images list', () {
      final p = ProductModel.fromSnapshot(_singleProductSnapshot());
      expect(p.images, ['img1.png', 'img2.png']);
    });

    test('parses double-encoded productAttributes', () {
      final p = ProductModel.fromSnapshot(_singleProductSnapshot());
      expect(p.productAttributes, hasLength(1));
      expect(p.productAttributes!.first.name, 'Color');
      expect(p.productAttributes!.first.values, containsAll(['Red', 'Blue']));
    });

    test('defaults currency to FCFA when key absent', () {
      final snap = _singleProductSnapshot()..remove('currency');
      final p = ProductModel.fromSnapshot(snap);
      expect(p.currency, 'FCFA');
    });

    test('defaults averageRating to 0 when absent', () {
      final snap = _singleProductSnapshot();
      snap['averageRating'] = null;
      final p = ProductModel.fromSnapshot(snap);
      expect(p.averageRating, 0.0);
    });

    test('defaults visibility to published for unknown value', () {
      final snap = _singleProductSnapshot();
      snap['visibility'] = 'draft';
      final p = ProductModel.fromSnapshot(snap);
      expect(p.visibility, ProductVisibility.published);
    });

    test('parses hidden visibility', () {
      final snap = _singleProductSnapshot();
      snap['visibility'] = 'hidden';
      final p = ProductModel.fromSnapshot(snap);
      expect(p.visibility, ProductVisibility.hidden);
    });

    test('parses reviewCount as int', () {
      final p = ProductModel.fromSnapshot(_singleProductSnapshot());
      expect(p.reviewCount, 12);
    });
  });

  // ── fromSnapshot — variable product ──────────────────────────────────────

  group('ProductModel.fromSnapshot — variable product', () {
    test('parses two double-encoded variations', () {
      final p = ProductModel.fromSnapshot(_variableProductSnapshot());
      expect(p.productVariations, hasLength(2));
    });

    test('variation stock values are restored', () {
      final p = ProductModel.fromSnapshot(_variableProductSnapshot());
      final stocks = p.productVariations!.map((v) => v.stock).toSet();
      expect(stocks, containsAll([5, 3]));
    });

    test('variation attributeValues are restored', () {
      final p = ProductModel.fromSnapshot(_variableProductSnapshot());
      final v1 = p.productVariations!.firstWhere((v) => v.id == 'v1');
      expect(v1.attributeValues, {'Color': 'Red', 'Size': 'M'});
    });
  });

  // ── toMap round-trip ──────────────────────────────────────────────────────

  group('ProductModel.toMap', () {
    test('includes all required keys', () {
      final snap = _singleProductSnapshot();
      final p = ProductModel.fromSnapshot(snap);
      final map = p.toMap();
      for (final key in [
        'title', 'userId', 'price', 'stock', 'thumbnail',
        'productType', 'currency', 'visibility',
      ]) {
        expect(map.containsKey(key), isTrue, reason: 'missing key: $key');
      }
    });

    test('price is serialized as string', () {
      final p = ProductModel.fromSnapshot(_singleProductSnapshot());
      final map = p.toMap();
      expect(map['price'], isA<String>());
    });

    test('stock is serialized as string', () {
      final p = ProductModel.fromSnapshot(_singleProductSnapshot());
      expect(p.toMap()['stock'], isA<String>());
    });

    test('visibility serialized as its name', () {
      final p = ProductModel.fromSnapshot(_singleProductSnapshot());
      expect(p.toMap()['visibility'], 'published');
    });

    test('productAttributes serialized as list of maps', () {
      final p = ProductModel.fromSnapshot(_singleProductSnapshot());
      final attrList = p.toMap()['productAttributes'] as List;
      expect(attrList, hasLength(1));
      expect(attrList.first, isA<Map>());
    });

    test('currency is preserved in map', () {
      final snap = _singleProductSnapshot(currency: 'EUR');
      final p = ProductModel.fromSnapshot(snap);
      expect(p.toMap()['currency'], 'EUR');
    });
  });

  // ── formattedCreatedAt / formattedUpdatedAt ───────────────────────────────

  group('ProductModel formatted dates', () {
    test('formattedCreatedAt contains the year', () {
      final p = ProductModel.fromSnapshot(_singleProductSnapshot());
      expect(p.formattedCreatedAt, contains('2024'));
    });

    test('formattedUpdatedAt contains the year', () {
      final p = ProductModel.fromSnapshot(_singleProductSnapshot());
      expect(p.formattedUpdatedAt, contains('2024'));
    });

    test('formattedCreatedAt falls back when createdAt is null', () {
      final p = ProductModel.empty();
      expect(p.formattedCreatedAt, isNotEmpty);
    });
  });
}
