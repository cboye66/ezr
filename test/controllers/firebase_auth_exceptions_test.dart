import 'package:easyriz/utils/exceptions/firebase_auth_exceptions.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('TFirebaseAuthException.message — known codes', () {
    test('email-already-in-use', () {
      expect(
        TFirebaseAuthException('email-already-in-use').message.toLowerCase(),
        contains('already registered'),
      );
    });

    test('invalid-email', () {
      expect(
        TFirebaseAuthException('invalid-email').message.toLowerCase(),
        contains('invalid'),
      );
    });

    test('weak-password', () {
      expect(
        TFirebaseAuthException('weak-password').message.toLowerCase(),
        contains('weak'),
      );
    });

    test('user-disabled', () {
      expect(
        TFirebaseAuthException('user-disabled').message.toLowerCase(),
        contains('disabled'),
      );
    });

    test('user-not-found', () {
      expect(
        TFirebaseAuthException('user-not-found').message.toLowerCase(),
        contains('user not found'),
      );
    });

    test('wrong-password', () {
      expect(
        TFirebaseAuthException('wrong-password').message.toLowerCase(),
        contains('password'),
      );
    });

    test('invalid-verification-code', () {
      expect(
        TFirebaseAuthException('invalid-verification-code').message.toLowerCase(),
        contains('verification code'),
      );
    });

    test('invalid-verification-id', () {
      expect(
        TFirebaseAuthException('invalid-verification-id').message.toLowerCase(),
        contains('verification id'),
      );
    });

    test('quota-exceeded', () {
      expect(
        TFirebaseAuthException('quota-exceeded').message.toLowerCase(),
        contains('quota'),
      );
    });

    test('email-already-exists', () {
      expect(
        TFirebaseAuthException('email-already-exists').message.toLowerCase(),
        contains('already exists'),
      );
    });

    test('provider-already-linked', () {
      expect(
        TFirebaseAuthException('provider-already-linked').message.toLowerCase(),
        contains('already linked'),
      );
    });

    test('requires-recent-login', () {
      expect(
        TFirebaseAuthException('requires-recent-login').message.toLowerCase(),
        contains('recent'),
      );
    });

    test('credential-already-in-use', () {
      expect(
        TFirebaseAuthException('credential-already-in-use').message.toLowerCase(),
        contains('credential'),
      );
    });

    test('user-mismatch', () {
      expect(
        TFirebaseAuthException('user-mismatch').message.toLowerCase(),
        contains('supplied credentials'),
      );
    });

    test('account-exists-with-different-credential', () {
      expect(
        TFirebaseAuthException('account-exists-with-different-credential').message.toLowerCase(),
        contains('account already exists'),
      );
    });

    test('operation-not-allowed', () {
      expect(
        TFirebaseAuthException('operation-not-allowed').message.toLowerCase(),
        contains('not allowed'),
      );
    });

    test('expired-action-code', () {
      expect(
        TFirebaseAuthException('expired-action-code').message.toLowerCase(),
        contains('expired'),
      );
    });

    test('invalid-action-code', () {
      expect(
        TFirebaseAuthException('invalid-action-code').message.toLowerCase(),
        contains('invalid'),
      );
    });

    test('missing-action-code', () {
      expect(
        TFirebaseAuthException('missing-action-code').message.toLowerCase(),
        contains('missing'),
      );
    });

    test('user-token-expired', () {
      expect(
        TFirebaseAuthException('user-token-expired').message.toLowerCase(),
        contains('token'),
      );
    });

    test('invalid-credential', () {
      expect(
        TFirebaseAuthException('invalid-credential').message.toLowerCase(),
        contains('credential'),
      );
    });

    test('user-token-revoked', () {
      expect(
        TFirebaseAuthException('user-token-revoked').message.toLowerCase(),
        contains('revoked'),
      );
    });

    test('session-cookie-expired', () {
      expect(
        TFirebaseAuthException('session-cookie-expired').message.toLowerCase(),
        contains('session'),
      );
    });

    test('uid-already-exists', () {
      expect(
        TFirebaseAuthException('uid-already-exists').message.toLowerCase(),
        contains('already in use'),
      );
    });

    test('internal-error', () {
      expect(
        TFirebaseAuthException('internal-error').message.toLowerCase(),
        contains('internal'),
      );
    });

    test('INVALID_LOGIN_CREDENTIALS (caps)', () {
      expect(
        TFirebaseAuthException('INVALID_LOGIN_CREDENTIALS').message.toLowerCase(),
        contains('invalid login'),
      );
    });

    test('web-storage-unsupported', () {
      expect(
        TFirebaseAuthException('web-storage-unsupported').message.toLowerCase(),
        contains('web storage'),
      );
    });

    test('app-not-authorized', () {
      expect(
        TFirebaseAuthException('app-not-authorized').message.toLowerCase(),
        contains('not authorized'),
      );
    });

    test('keychain-error', () {
      expect(
        TFirebaseAuthException('keychain-error').message.toLowerCase(),
        contains('keychain'),
      );
    });

    test('app-deleted', () {
      expect(
        TFirebaseAuthException('app-deleted').message.toLowerCase(),
        contains('deleted'),
      );
    });
  });

  group('TFirebaseAuthException.message — default fallback', () {
    test('completely unknown code falls through to default', () {
      final msg = TFirebaseAuthException('totally-unknown-9999').message;
      expect(msg, isNotEmpty);
      expect(msg.toLowerCase(), contains('unexpected'));
    });

    test('empty string falls through to default', () {
      final msg = TFirebaseAuthException('').message;
      expect(msg, isNotEmpty);
    });

    test('all known codes return non-empty messages', () {
      const known = [
        'email-already-in-use', 'invalid-email', 'weak-password', 'user-disabled',
        'user-not-found', 'wrong-password', 'invalid-verification-code',
        'invalid-verification-id', 'quota-exceeded', 'email-already-exists',
        'provider-already-linked', 'requires-recent-login', 'credential-already-in-use',
        'user-mismatch', 'account-exists-with-different-credential', 'operation-not-allowed',
        'expired-action-code', 'invalid-action-code', 'missing-action-code',
        'user-token-expired', 'invalid-credential', 'user-token-revoked',
        'invalid-message-payload', 'invalid-sender', 'invalid-recipient-email',
        'missing-iframe-start', 'missing-iframe-end', 'missing-iframe-src',
        'auth-domain-config-required', 'missing-app-credential', 'invalid-app-credential',
        'session-cookie-expired', 'uid-already-exists', 'invalid-cordova-configuration',
        'app-deleted', 'user-token-mismatch', 'web-storage-unsupported',
        'app-not-authorized', 'keychain-error', 'internal-error', 'INVALID_LOGIN_CREDENTIALS',
      ];
      for (final code in known) {
        final msg = TFirebaseAuthException(code).message;
        expect(msg, isNotEmpty, reason: 'code "$code" returned empty message');
      }
    });
  });
}
