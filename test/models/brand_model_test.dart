import 'dart:convert';

import 'package:easyriz/features/shop/models/brands/brand_model.dart';
import 'package:flutter_test/flutter_test.dart';

BrandModel _brand() => BrandModel(
      id: 'b1',
      userId: 'u1',
      name: 'Nike',
      image: 'https://example.com/nike.png',
      isFeatured: true,
      productsCount: 42,
      createdAt: DateTime(2023, 1, 15),
      updatedAt: DateTime(2024, 3, 20),
    );

// Builds a snapshot the way Supabase returns it (productsCount as int).
Map<String, dynamic> _dbSnapshot(BrandModel b) => {
      'id': b.id,
      'userId': b.userId,
      'name': b.name,
      'image': b.image,
      'isFeatured': b.isFeatured,
      'productsCount': b.productsCount, // int from DB
      'createdAt': b.createdAt?.toIso8601String(),
      'updatedAt': b.updatedAt?.toIso8601String(),
    };

void main() {
  group('BrandModel.empty()', () {
    test('creates brand with empty strings', () {
      final b = BrandModel.empty();
      expect(b.name, '');
      expect(b.userId, '');
      expect(b.image, '');
    });
    test('isFeatured is false', () {
      expect(BrandModel.empty().isFeatured, isFalse);
    });
  });

  group('BrandModel fromSnapshot', () {
    test('restores all fields from DB-style snapshot', () {
      final restored = BrandModel.fromSnapshot(_dbSnapshot(_brand()));
      expect(restored.id, 'b1');
      expect(restored.name, 'Nike');
      expect(restored.userId, 'u1');
      expect(restored.image, 'https://example.com/nike.png');
      expect(restored.isFeatured, isTrue);
      expect(restored.productsCount, 42);
      expect(restored.createdAt, DateTime(2023, 1, 15));
      expect(restored.updatedAt, DateTime(2024, 3, 20));
    });

    test('handles null dates', () {
      final map = {
        'id': 'b2',
        'userId': 'u1',
        'name': 'Adidas',
        'image': 'img.png',
        'isFeatured': false,
        'productsCount': 0,
        'createdAt': null,
        'updatedAt': null,
      };
      final restored = BrandModel.fromSnapshot(map);
      expect(restored.createdAt, isNull);
      expect(restored.updatedAt, isNull);
    });
  });

  group('BrandModel.fromProductSnapshot', () {
    test('parses productsCount from string', () {
      final map = {
        'id': 'b1',
        'userId': 'u1',
        'name': 'Puma',
        'image': 'img.png',
        'isFeatured': false,
        'productsCount': '10',
        'createdAt': null,
        'updatedAt': null,
      };
      final b = BrandModel.fromProductSnapshot(map);
      expect(b.productsCount, 10);
    });

    test('handles zero productsCount string', () {
      final map = {
        'id': 'b2', 'userId': 'u1', 'name': 'X', 'image': 'x.png',
        'isFeatured': false, 'productsCount': '0', 'createdAt': null, 'updatedAt': null,
      };
      expect(BrandModel.fromProductSnapshot(map).productsCount, 0);
    });
  });

  group('BrandModel toJson / fromProductSnapshot round-trip', () {
    // toJson() uses toMap() which stores productsCount as a String.
    // fromProductSnapshot() uses int.parse() so it handles that correctly.
    test('round-trips name, isFeatured, productsCount', () {
      final b = _brand();
      final map = jsonDecode(b.toJson()) as Map<String, dynamic>;
      final restored = BrandModel.fromProductSnapshot(map);
      expect(restored.name, b.name);
      expect(restored.isFeatured, b.isFeatured);
      expect(restored.productsCount, b.productsCount);
    });
  });

  group('BrandModel.formattedCreatedAt', () {
    test('returns non-empty string when createdAt is set', () {
      expect(_brand().formattedCreatedAt, isNotEmpty);
    });
    test('contains year', () {
      expect(_brand().formattedCreatedAt, contains('2023'));
    });
  });
}
