import 'package:easyriz/utils/formatters/formatter.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('EasyRFormatter.formatDate', () {
    test('formats a known date correctly', () {
      final date = DateTime(2024, 3, 15, 9, 5);
      final result = EasyRFormatter.formatDate(date);
      expect(result, '15/03/2024 at 09:05');
    });

    test('falls back to now when null is passed (returns non-empty string)', () {
      final result = EasyRFormatter.formatDate(null);
      expect(result, isNotEmpty);
    });
  });

  group('EasyRFormatter.formatPhoneNumber', () {
    test('formats 10-digit number', () {
      expect(EasyRFormatter.formatPhoneNumber('1234567890'), '(123) 456 7890');
    });
    test('formats 11-digit number', () {
      expect(EasyRFormatter.formatPhoneNumber('12345678901'), '(1234) 567 8901');
    });
    test('returns unchanged for other lengths', () {
      expect(EasyRFormatter.formatPhoneNumber('123456'), '123456');
    });
  });

  group('EasyRFormatter.internationalFormatPhoneNumber', () {
    test('formats a 12-digit international number', () {
      final result = EasyRFormatter.internationalFormatPhoneNumber('237612345678');
      expect(result, isNotEmpty);
      expect(result, contains('+'));
    });
  });

  group('EasyRFormatter.formatCurrency', () {
    test('formats a whole dollar amount', () {
      final result = EasyRFormatter.formatCurrency(100.0);
      expect(result, contains('100'));
    });
    test('formats a decimal amount', () {
      final result = EasyRFormatter.formatCurrency(9.99);
      expect(result, contains('9.99'));
    });
  });
}
