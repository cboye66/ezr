import 'package:easyriz/features/shop/models/products/product_attribute_model.dart';
import 'package:easyriz/features/shop/models/products/product_variation_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ProductAttributeModel', () {
    test('toMap / fromMap round-trip', () {
      final attr = ProductAttributeModel(name: 'Color', values: ['Red', 'Blue', 'Green']);
      final map = attr.toMap();
      final restored = ProductAttributeModel.fromMap(map);
      expect(restored.name, 'Color');
      expect(restored.values, ['Red', 'Blue', 'Green']);
    });

    test('handles null name in fromMap', () {
      final map = {'name': null, 'values': <String>[]};
      final attr = ProductAttributeModel.fromMap(map);
      expect(attr.name, '');
    });

    test('handles empty values list', () {
      final attr = ProductAttributeModel(name: 'Size', values: []);
      final map = attr.toMap();
      final restored = ProductAttributeModel.fromMap(map);
      expect(restored.values, isEmpty);
    });
  });

  group('ProductVariationModel', () {
    test('empty() has empty id and attributeValues', () {
      final v = ProductVariationModel.empty();
      expect(v.id, '');
      expect(v.attributeValues, isEmpty);
    });

    test('toMap / fromMap round-trip', () {
      final variation = ProductVariationModel(
        id: 'v1',
        sku: 'SKU-001',
        image: 'https://example.com/img.png',
        description: 'Red medium',
        price: 5000.0,
        salePrice: 4500.0,
        stock: 10,
        soldQuantity: 3,
        attributeValues: {'Color': 'Red', 'Size': 'M'},
      );
      final map = variation.toMap();
      final restored = ProductVariationModel.fromMap(map);
      expect(restored.id, 'v1');
      expect(restored.sku, 'SKU-001');
      expect(restored.price, 5000.0);
      expect(restored.salePrice, 4500.0);
      expect(restored.stock, 10);
      expect(restored.attributeValues, {'Color': 'Red', 'Size': 'M'});
    });

    test('image is an Rx observable', () {
      final v = ProductVariationModel(id: 'v1', attributeValues: {});
      expect(v.image.value, '');
      v.image.value = 'new-image.png';
      expect(v.image.value, 'new-image.png');
    });

    test('toMap serializes image as plain string (not Rx)', () {
      final v = ProductVariationModel(id: 'v1', image: 'img.png', attributeValues: {});
      final map = v.toMap();
      expect(map['image'], isA<String>());
      expect(map['image'], 'img.png');
    });

    test('defaults stock and soldQuantity to 0 in fromMap when absent', () {
      final map = {
        'id': 'v2',
        'sku': '',
        'image': '',
        'description': '',
        'price': 100.0,
        'salePrice': 0.0,
        'stock': null,
        'soldQuantity': null,
        'attributeValues': <String, String>{},
      };
      final v = ProductVariationModel.fromMap(map);
      expect(v.stock, 0);
      expect(v.soldQuantity, 0);
    });
  });
}
