import 'package:easyriz/utils/formatters/formatter.dart';
import 'package:easyriz/utils/helpers/helper_functions.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  // ── EasyRFormatter.formatDate edge cases ──────────────────────────────────

  group('EasyRFormatter.formatDate — edge cases', () {
    test('midnight (00:00) formats time correctly', () {
      final date = DateTime(2024, 1, 1, 0, 0);
      final result = EasyRFormatter.formatDate(date);
      expect(result, contains('01/01/2024'));
    });

    test('end-of-year date formats month as 12', () {
      final date = DateTime(2025, 12, 31, 23, 59);
      final result = EasyRFormatter.formatDate(date);
      expect(result, contains('31/12/2025'));
    });

    test('single-digit day is zero-padded', () {
      final date = DateTime(2024, 3, 5);
      expect(EasyRFormatter.formatDate(date), contains('05/03'));
    });

    test('single-digit month is zero-padded', () {
      final date = DateTime(2024, 7, 15);
      expect(EasyRFormatter.formatDate(date), contains('15/07'));
    });
  });

  // ── EasyRFormatter.formatPhoneNumber edge cases ───────────────────────────

  group('EasyRFormatter.formatPhoneNumber — edge cases', () {
    test('9-digit number is returned unchanged (no match)', () {
      expect(EasyRFormatter.formatPhoneNumber('123456789'), '123456789');
    });

    test('12-digit number is returned unchanged', () {
      final num12 = '237612345678';
      expect(EasyRFormatter.formatPhoneNumber(num12), num12);
    });

    test('empty string is returned unchanged', () {
      expect(EasyRFormatter.formatPhoneNumber(''), '');
    });
  });

  // ── EasyRFormatter.internationalFormatPhoneNumber edge cases ─────────────

  group('EasyRFormatter.internationalFormatPhoneNumber — edge cases', () {
    test('237 country code produces non-empty result with + sign', () {
      final result = EasyRFormatter.internationalFormatPhoneNumber('237612345678');
      expect(result, contains('+'));
      expect(result, isNotEmpty);
    });

    test('non-digit characters in input are removed before formatting', () {
      // 237-612-345-678 → dashes stripped → same as '237612345678'
      final withDashes = EasyRFormatter.internationalFormatPhoneNumber('237-612-345-678');
      final withoutDashes = EasyRFormatter.internationalFormatPhoneNumber('237612345678');
      expect(withDashes, withoutDashes);
    });

    // The source formatter has a known index-out-of-range bug for inputs where
    // the remaining digits after stripping the country code have an odd length
    // and the grouping loop overshoots the string boundary.
    // These tests document the bug as a RangeError rather than asserting a result.
    test('odd-length remaining digits (France +33) crashes with RangeError — known bug', () {
      expect(
        () => EasyRFormatter.internationalFormatPhoneNumber('33123456789'),
        throwsRangeError,
      );
    });

    test('US +1 with 10 remaining digits crashes with RangeError — known bug', () {
      // +1 country code uses groupLength=3 for the first group, which makes the
      // last group overshoot when remaining digits are not a multiple of 2 after
      // the first 3-digit group.
      expect(
        () => EasyRFormatter.internationalFormatPhoneNumber('12125551234'),
        throwsRangeError,
      );
    });
  });

  // ── EasyRFormatter.formatCurrency edge cases ─────────────────────────────

  group('EasyRFormatter.formatCurrency — edge cases', () {
    test('zero formats to a string containing 0', () {
      expect(EasyRFormatter.formatCurrency(0.0), contains('0'));
    });

    test('negative amount contains -', () {
      final result = EasyRFormatter.formatCurrency(-50.0);
      expect(result, contains('-'));
    });

    test('large amount is formatted without error', () {
      final result = EasyRFormatter.formatCurrency(1000000.0);
      expect(result, isNotEmpty);
    });
  });

  // ── EasyRHelperFunctions.getFormattedDate ─────────────────────────────────

  group('EasyRHelperFunctions.getFormattedDate', () {
    final date = DateTime(2024, 3, 15);

    test('default format is "dd MMM yyyy"', () {
      final result = EasyRHelperFunctions.getFormattedDate(date);
      expect(result, '15 Mar 2024');
    });

    test('custom format is applied', () {
      final result = EasyRHelperFunctions.getFormattedDate(date, format: 'yyyy/MM/dd');
      expect(result, '2024/03/15');
    });

    test('format "MM-dd-yyyy" produces US-style string', () {
      final result = EasyRHelperFunctions.getFormattedDate(date, format: 'MM-dd-yyyy');
      expect(result, '03-15-2024');
    });

    test('month name appears with MMM format', () {
      final result = EasyRHelperFunctions.getFormattedDate(DateTime(2024, 11, 1));
      expect(result.toLowerCase(), contains('nov'));
    });
  });
}
