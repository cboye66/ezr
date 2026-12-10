import 'package:easyriz/utils/exceptions/format_exceptions.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('EasyRFormatException default constructor', () {
    test('uses default message when no argument given', () {
      const e = EasyRFormatException();
      expect(e.message, isNotEmpty);
      expect(e.formattedMessage, e.message);
    });

    test('uses provided message when given', () {
      const e = EasyRFormatException('custom error');
      expect(e.message, 'custom error');
    });
  });

  group('EasyRFormatException.fromMessage', () {
    test('creates exception with given message', () {
      final e = EasyRFormatException.fromMessage('something broke');
      expect(e.message, 'something broke');
      expect(e.formattedMessage, 'something broke');
    });
  });

  group('EasyRFormatException.fromCode — known codes', () {
    test('invalid-email-format → mentions email', () {
      final e = EasyRFormatException.fromCode('invalid-email-format');
      expect(e.message.toLowerCase(), contains('email'));
    });

    test('invalid-phone-number-format → mentions phone number', () {
      final e = EasyRFormatException.fromCode('invalid-phone-number-format');
      expect(e.message.toLowerCase(), contains('phone number'));
    });

    test('invalid-date-format → mentions date', () {
      final e = EasyRFormatException.fromCode('invalid-date-format');
      expect(e.message.toLowerCase(), contains('date'));
    });

    test('invalid-url-format → mentions url', () {
      final e = EasyRFormatException.fromCode('invalid-url-format');
      expect(e.message.toLowerCase(), contains('url'));
    });

    test('invalid-credit-card-format → mentions credit card', () {
      final e = EasyRFormatException.fromCode('invalid-credit-card-format');
      expect(e.message.toLowerCase(), contains('credit card'));
    });

    test('invalid-numeric-format → mentions numeric', () {
      final e = EasyRFormatException.fromCode('invalid-numeric-format');
      expect(e.message.toLowerCase(), contains('numeric'));
    });
  });

  group('EasyRFormatException.fromCode — default fallback', () {
    test('unknown code returns non-empty default message', () {
      final e = EasyRFormatException.fromCode('no-such-code');
      expect(e.message, isNotEmpty);
    });

    test('empty code returns non-empty default message', () {
      final e = EasyRFormatException.fromCode('');
      expect(e.message, isNotEmpty);
    });

    test('all known codes return non-empty messages', () {
      const known = [
        'invalid-email-format',
        'invalid-phone-number-format',
        'invalid-date-format',
        'invalid-url-format',
        'invalid-credit-card-format',
        'invalid-numeric-format',
      ];
      for (final code in known) {
        final e = EasyRFormatException.fromCode(code);
        expect(e.message, isNotEmpty, reason: 'code "$code" returned empty message');
      }
    });
  });
}
