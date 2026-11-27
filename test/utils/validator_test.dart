import 'package:easyriz/utils/validators/validation.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('EasyRValidator.validateEmptyText', () {
    test('returns error when value is null', () {
      expect(EasyRValidator.validateEmptyText('Name', null), isNotNull);
    });
    test('returns error when value is empty string', () {
      expect(EasyRValidator.validateEmptyText('Name', ''), isNotNull);
    });
    test('returns null for non-empty value', () {
      expect(EasyRValidator.validateEmptyText('Name', 'John'), isNull);
    });
    test('error message contains field name', () {
      final msg = EasyRValidator.validateEmptyText('Email', '');
      expect(msg, contains('Email'));
    });
  });

  group('EasyRValidator.validateEmail', () {
    test('returns error for null', () {
      expect(EasyRValidator.validateEmail(null), isNotNull);
    });
    test('returns error for empty string', () {
      expect(EasyRValidator.validateEmail(''), isNotNull);
    });
    test('returns error for missing @', () {
      expect(EasyRValidator.validateEmail('notanemail'), isNotNull);
    });
    test('returns error for missing domain', () {
      expect(EasyRValidator.validateEmail('user@'), isNotNull);
    });
    test('returns error for missing TLD', () {
      expect(EasyRValidator.validateEmail('user@domain'), isNotNull);
    });
    test('returns null for valid email', () {
      expect(EasyRValidator.validateEmail('user@example.com'), isNull);
    });
    test('returns null for email with subdomain', () {
      expect(EasyRValidator.validateEmail('user@mail.example.com'), isNull);
    });
    test('returns error for email with plus sign (not supported by current regex)', () {
      // The validator regex ^[\w-.]+@ does not include +, so plus-tagged addresses
      // are intentionally rejected. Document this known limitation.
      expect(EasyRValidator.validateEmail('user+tag@example.com'), isNotNull);
    });
  });

  group('EasyRValidator.validatePassword', () {
    test('returns error for null', () {
      expect(EasyRValidator.validatePassword(null), isNotNull);
    });
    test('returns error for empty string', () {
      expect(EasyRValidator.validatePassword(''), isNotNull);
    });
    test('returns error for too short password', () {
      expect(EasyRValidator.validatePassword('Ab1!'), isNotNull);
    });
    test('returns error for no uppercase', () {
      expect(EasyRValidator.validatePassword('password1!'), isNotNull);
    });
    test('returns error for no digit', () {
      expect(EasyRValidator.validatePassword('Password!'), isNotNull);
    });
    test('returns error for no special character', () {
      expect(EasyRValidator.validatePassword('Password1'), isNotNull);
    });
    test('returns null for valid password', () {
      expect(EasyRValidator.validatePassword('Password1!'), isNull);
    });
    test('returns null for strong password', () {
      expect(EasyRValidator.validatePassword('MyStr0ng#Pass'), isNull);
    });
  });

  group('EasyRValidator.validatePhoneNumber', () {
    test('returns error for null', () {
      expect(EasyRValidator.validatePhoneNumber(null), isNotNull);
    });
    test('returns error for empty string', () {
      expect(EasyRValidator.validatePhoneNumber(''), isNotNull);
    });
    test('returns error for too short number', () {
      expect(EasyRValidator.validatePhoneNumber('12345'), isNotNull);
    });
    test('returns error for non-digit characters', () {
      expect(EasyRValidator.validatePhoneNumber('123-456-789'), isNotNull);
    });
    test('returns null for 10-digit number', () {
      expect(EasyRValidator.validatePhoneNumber('1234567890'), isNull);
    });
    test('returns null for 13-digit number', () {
      expect(EasyRValidator.validatePhoneNumber('2376789012345'), isNull);
    });
    test('returns error for 14-digit number', () {
      expect(EasyRValidator.validatePhoneNumber('23767890123456'), isNotNull);
    });
  });

  group('EasyRValidator.validateUsername', () {
    test('returns error for null', () {
      expect(EasyRValidator.validateUsername(null), isNotNull);
    });
    test('returns error for empty string', () {
      expect(EasyRValidator.validateUsername(''), isNotNull);
    });
    test('returns error for too short (< 3 chars)', () {
      expect(EasyRValidator.validateUsername('ab'), isNotNull);
    });
    test('returns error for too long (> 20 chars)', () {
      expect(EasyRValidator.validateUsername('a' * 21), isNotNull);
    });
    test('returns error for leading underscore', () {
      expect(EasyRValidator.validateUsername('_username'), isNotNull);
    });
    test('returns error for trailing hyphen', () {
      expect(EasyRValidator.validateUsername('username-'), isNotNull);
    });
    test('returns error for spaces', () {
      expect(EasyRValidator.validateUsername('user name'), isNotNull);
    });
    test('returns null for valid username', () {
      expect(EasyRValidator.validateUsername('john_doe'), isNull);
    });
    test('returns null for username with hyphen in middle', () {
      expect(EasyRValidator.validateUsername('john-doe'), isNull);
    });
    test('returns null for alphanumeric username', () {
      expect(EasyRValidator.validateUsername('User123'), isNull);
    });
  });
}
