import 'package:easyriz/utils/helpers/helper_functions.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  // ── capitalize ────────────────────────────────────────────────────────────

  group('EasyRHelperFunctions.capitalize', () {
    test('capitalizes first letter of lowercase word', () {
      expect(EasyRHelperFunctions.capitalize('hello'), 'Hello');
    });

    test('capitalizes first letter and leaves rest unchanged', () {
      expect(EasyRHelperFunctions.capitalize('hELLO'), 'HELLO');
    });

    test('no-op when first letter is already uppercase', () {
      expect(EasyRHelperFunctions.capitalize('World'), 'World');
    });

    test('returns empty string when given empty string (no crash)', () {
      expect(EasyRHelperFunctions.capitalize(''), '');
    });

    test('handles single character', () {
      expect(EasyRHelperFunctions.capitalize('a'), 'A');
    });
  });

  // ── truncateText ──────────────────────────────────────────────────────────

  group('EasyRHelperFunctions.truncateText', () {
    test('returns original text when shorter than maxLength', () {
      expect(EasyRHelperFunctions.truncateText('hi', 10), 'hi');
    });

    test('returns original text when exactly maxLength', () {
      expect(EasyRHelperFunctions.truncateText('hello', 5), 'hello');
    });

    test('truncates and appends ellipsis when longer than maxLength', () {
      expect(EasyRHelperFunctions.truncateText('hello world', 5), 'hello...');
    });

    test('empty string returns empty string', () {
      expect(EasyRHelperFunctions.truncateText('', 5), '');
    });
  });

  // ── getStartOfWeek ────────────────────────────────────────────────────────

  group('EasyRHelperFunctions.getStartOfWeek', () {
    test('Monday returns itself at midnight', () {
      final monday = DateTime(2026, 11, 23); // known Monday
      final result = EasyRHelperFunctions.getStartOfWeek(monday);
      expect(result, DateTime(2026, 11, 23, 0, 0, 0, 0, 0));
    });

    test('Wednesday returns the preceding Monday', () {
      final wednesday = DateTime(2026, 11, 25); // known Wednesday
      final result = EasyRHelperFunctions.getStartOfWeek(wednesday);
      expect(result.weekday, 1); // Monday
      expect(result, DateTime(2026, 11, 23, 0, 0, 0, 0, 0));
    });

    test('Sunday returns the preceding Monday', () {
      final sunday = DateTime(2026, 11, 29); // known Sunday
      final result = EasyRHelperFunctions.getStartOfWeek(sunday);
      expect(result.weekday, 1); // Monday
      expect(result, DateTime(2026, 11, 23, 0, 0, 0, 0, 0));
    });

    test('result always has time zeroed out', () {
      final midWeek = DateTime(2026, 11, 26, 14, 30, 0); // Thursday afternoon
      final result = EasyRHelperFunctions.getStartOfWeek(midWeek);
      expect(result.hour, 0);
      expect(result.minute, 0);
      expect(result.second, 0);
    });
  });

  // ── removeDuplicates ──────────────────────────────────────────────────────

  group('EasyRHelperFunctions.removeDuplicates', () {
    test('removes duplicate integers', () {
      final result = EasyRHelperFunctions.removeDuplicates([1, 2, 2, 3, 3, 3]);
      expect(result.toSet(), {1, 2, 3});
      expect(result.length, 3);
    });

    test('removes duplicate strings', () {
      final result = EasyRHelperFunctions.removeDuplicates(['a', 'b', 'a']);
      expect(result.toSet(), {'a', 'b'});
      expect(result.length, 2);
    });

    test('empty list returns empty list', () {
      expect(EasyRHelperFunctions.removeDuplicates<int>([]), isEmpty);
    });

    test('list with no duplicates is unchanged in content', () {
      final result = EasyRHelperFunctions.removeDuplicates([1, 2, 3]);
      expect(result.toSet(), {1, 2, 3});
    });
  });
}
