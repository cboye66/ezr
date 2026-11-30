import 'package:easyriz/features/shop/controllers/product/product_error_mapping.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('mapProductErrorToKey — create (isEdit: false)', () {
    test('Select Brand throws → selectBrand', () {
      expect(
        mapProductErrorToKey('Select Brand for this product'),
        'selectBrand',
      );
    });

    test('Select Category throws → selectCategory', () {
      expect(
        mapProductErrorToKey('Select Category for this product'),
        'selectCategory',
      );
    });

    test('Thumbnail (capital) throws → selectThumbnail', () {
      expect(
        mapProductErrorToKey('Upload Product Thumbnail Image'),
        'selectThumbnail',
      );
    });

    test('thumbnail (lowercase) throws → selectThumbnail', () {
      expect(
        mapProductErrorToKey('Select Product thumbnail Image'),
        'selectThumbnail',
      );
    });

    test('no variations throws → noVariations', () {
      expect(
        mapProductErrorToKey('There are no variations for the Product Type Variable.'),
        'noVariations',
      );
    });

    test('Variation data error prefix → variationDataError', () {
      expect(
        mapProductErrorToKey('Variation data error:1,3'),
        'variationDataError',
      );
    });

    test('unknown error → createItemError when isEdit=false', () {
      expect(
        mapProductErrorToKey('Something completely unexpected'),
        'createItemError',
      );
    });

    test('empty string → createItemError when isEdit=false', () {
      expect(mapProductErrorToKey(''), 'createItemError');
    });
  });

  group('mapProductErrorToKey — edit (isEdit: true)', () {
    test('known error still maps correctly regardless of isEdit', () {
      expect(
        mapProductErrorToKey('Select Brand for this product', isEdit: true),
        'selectBrand',
      );
    });

    test('unknown error → updateItemError when isEdit=true', () {
      expect(
        mapProductErrorToKey('Something completely unexpected', isEdit: true),
        'updateItemError',
      );
    });
  });

  group('extractVariationRowIndices', () {
    test('returns empty list for non-variation error', () {
      expect(extractVariationRowIndices('Select Brand'), isEmpty);
    });

    test('returns empty list for empty string', () {
      expect(extractVariationRowIndices(''), isEmpty);
    });

    test('parses a single row index', () {
      expect(extractVariationRowIndices('Variation data error:2'), ['2']);
    });

    test('parses multiple comma-separated indices', () {
      expect(
        extractVariationRowIndices('Variation data error:1,3,5'),
        ['1', '3', '5'],
      );
    });

    test('handles trailing comma gracefully', () {
      final result = extractVariationRowIndices('Variation data error:1,2,');
      // trailing empty string filtered out
      expect(result.where((s) => s.isNotEmpty).toList(), ['1', '2']);
    });

    test('prefix only with no indices returns empty list', () {
      expect(extractVariationRowIndices('Variation data error:'), isEmpty);
    });
  });

  group('variationRowError message substitution', () {
    // The ARB key variationRowError returns "Variation #n has invalid or missing data"
    // The controller does .replaceAll('#n', n) for each index.
    test('#n is replaced correctly', () {
      const template = 'Variation #n has invalid or missing data';
      final result = template.replaceAll('#n', '3');
      expect(result, 'Variation 3 has invalid or missing data');
    });

    test('multiple rows produce comma-separated messages', () {
      const template = 'Variation #n has invalid or missing data';
      final indices = extractVariationRowIndices('Variation data error:1,2');
      final msg = indices.map((n) => template.replaceAll('#n', n)).join(', ');
      expect(msg, contains('Variation 1'));
      expect(msg, contains('Variation 2'));
      expect(msg, contains(','));
    });
  });
}
