import 'package:easyriz/utils/exceptions/platform_exceptions.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('TPlatformException.message — known codes', () {
    test('INVALID_LOGIN_CREDENTIALS', () {
      expect(
        TPlatformException('INVALID_LOGIN_CREDENTIALS').message.toLowerCase(),
        contains('invalid login'),
      );
    });

    test('too-many-requests', () {
      expect(
        TPlatformException('too-many-requests').message.toLowerCase(),
        contains('too many'),
      );
    });

    test('invalid-argument', () {
      expect(
        TPlatformException('invalid-argument').message.toLowerCase(),
        contains('invalid argument'),
      );
    });

    test('invalid-password', () {
      expect(
        TPlatformException('invalid-password').message.toLowerCase(),
        contains('password'),
      );
    });

    test('invalid-phone-number', () {
      expect(
        TPlatformException('invalid-phone-number').message.toLowerCase(),
        contains('phone number'),
      );
    });

    test('operation-not-allowed', () {
      expect(
        TPlatformException('operation-not-allowed').message.toLowerCase(),
        contains('disabled'),
      );
    });

    test('session-cookie-expired', () {
      expect(
        TPlatformException('session-cookie-expired').message.toLowerCase(),
        contains('expired'),
      );
    });

    test('uid-already-exists', () {
      expect(
        TPlatformException('uid-already-exists').message.toLowerCase(),
        contains('already in use'),
      );
    });

    test('sign_in_failed', () {
      expect(
        TPlatformException('sign_in_failed').message.toLowerCase(),
        contains('sign-in failed'),
      );
    });

    test('network-request-failed', () {
      expect(
        TPlatformException('network-request-failed').message.toLowerCase(),
        contains('network'),
      );
    });

    test('internal-error', () {
      expect(
        TPlatformException('internal-error').message.toLowerCase(),
        contains('internal'),
      );
    });

    test('invalid-verification-code', () {
      expect(
        TPlatformException('invalid-verification-code').message.toLowerCase(),
        contains('verification code'),
      );
    });

    test('invalid-verification-id', () {
      expect(
        TPlatformException('invalid-verification-id').message.toLowerCase(),
        contains('verification id'),
      );
    });

    test('quota-exceeded', () {
      expect(
        TPlatformException('quota-exceeded').message.toLowerCase(),
        contains('quota'),
      );
    });
  });

  group('TPlatformException.message — default fallback', () {
    test('unknown code falls through to default', () {
      final msg = TPlatformException('some-unrecognised-code').message;
      expect(msg, isNotEmpty);
      expect(msg.toLowerCase(), contains('unexpected'));
    });

    test('empty string falls through to default', () {
      expect(TPlatformException('').message, isNotEmpty);
    });

    test('all known codes return non-empty messages', () {
      const known = [
        'INVALID_LOGIN_CREDENTIALS', 'too-many-requests', 'invalid-argument',
        'invalid-password', 'invalid-phone-number', 'operation-not-allowed',
        'session-cookie-expired', 'uid-already-exists', 'sign_in_failed',
        'network-request-failed', 'internal-error', 'invalid-verification-code',
        'invalid-verification-id', 'quota-exceeded',
      ];
      for (final code in known) {
        final msg = TPlatformException(code).message;
        expect(msg, isNotEmpty, reason: 'code "$code" returned empty message');
      }
    });
  });
}
