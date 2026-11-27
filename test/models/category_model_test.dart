import 'package:easyriz/features/shop/models/categories/category_model.dart';
import 'package:flutter_test/flutter_test.dart';

CategoryModel _category() => CategoryModel(
      id: 'c1',
      name: 'Electronics',
      image: 'https://example.com/electronics.png',
      userId: 'u1',
      parentId: null,
      isFeatured: true,
      createdAt: DateTime(2023, 5, 10),
      updatedAt: DateTime(2024, 1, 1),
    );

void main() {
  group('CategoryModel.empty()', () {
    test('creates with empty strings', () {
      final c = CategoryModel.empty();
      expect(c.name, '');
      expect(c.userId, '');
      expect(c.image, '');
    });
    test('isFeatured is false', () {
      expect(CategoryModel.empty().isFeatured, isFalse);
    });
  });

  group('CategoryModel toMap / fromSnapshot round-trip', () {
    test('restores all fields', () {
      final c = _category();
      // toMap uses parentId!.isNotEmpty — set parentId to '' so it doesn't throw
      c.parentId = '';
      final map = c.toMapWithId();
      final restored = CategoryModel.fromSnapshot(map);
      expect(restored.id, 'c1');
      expect(restored.name, 'Electronics');
      expect(restored.userId, 'u1');
      expect(restored.isFeatured, isTrue);
      expect(restored.createdAt, DateTime(2023, 5, 10));
    });

    test('handles null dates', () {
      final c = CategoryModel(
        id: 'c2', name: 'Books', image: 'img.png', userId: 'u1', parentId: '',
      );
      final map = c.toMapWithId();
      final restored = CategoryModel.fromSnapshot(map);
      expect(restored.createdAt, isNull);
      expect(restored.updatedAt, isNull);
    });

    test('handles non-null parentId', () {
      final c = CategoryModel(
        id: 'c3', name: 'Phones', image: 'img.png', userId: 'u1', parentId: 'c1',
      );
      final map = c.toMapWithId();
      final restored = CategoryModel.fromSnapshot(map);
      expect(restored.parentId, 'c1');
    });
  });

  group('CategoryModel toJson / fromJson round-trip', () {
    test('round-trips via JSON string', () {
      final c = CategoryModel(
        id: 'c4', name: 'Clothing', image: 'img.png', userId: 'u1', parentId: '',
      );
      final json = c.toJson();
      final restored = CategoryModel.fromJson(json);
      expect(restored.name, 'Clothing');
    });
  });

  group('CategoryModel.formattedCreatedAt', () {
    test('returns non-empty string', () {
      final c = _category();
      c.parentId = '';
      expect(c.formattedCreatedAt, isNotEmpty);
    });
  });
}
