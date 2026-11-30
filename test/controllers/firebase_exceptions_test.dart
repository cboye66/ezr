import 'package:easyriz/utils/exceptions/firebase_exceptions.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('TFirebaseException.message', () {
    test('unknown → mentions "unknown Firebase error"', () {
      expect(TFirebaseException('unknown').message.toLowerCase(), contains('unknown'));
    });

    test('user-disabled → mentions disabled', () {
      expect(TFirebaseException('user-disabled').message.toLowerCase(), contains('disabled'));
    });

    test('user-not-found → mentions "no user found"', () {
      expect(TFirebaseException('user-not-found').message.toLowerCase(), contains('no user found'));
    });

    test('invalid-email → mentions invalid email', () {
      expect(TFirebaseException('invalid-email').message.toLowerCase(), contains('invalid'));
    });

    test('email-already-in-use → mentions already registered', () {
      expect(TFirebaseException('email-already-in-use').message.toLowerCase(), contains('already registered'));
    });

    test('wrong-password → mentions password', () {
      expect(TFirebaseException('wrong-password').message.toLowerCase(), contains('password'));
    });

    test('weak-password → mentions weak', () {
      expect(TFirebaseException('weak-password').message.toLowerCase(), contains('weak'));
    });

    test('requires-recent-login → mentions recent authentication', () {
      expect(TFirebaseException('requires-recent-login').message.toLowerCase(), contains('recent'));
    });

    test('expired-action-code → mentions expired', () {
      expect(TFirebaseException('expired-action-code').message.toLowerCase(), contains('expired'));
    });

    test('unknown code falls through to default message', () {
      expect(TFirebaseException('totally-unknown-code').message, isNotEmpty);
    });
  });
}
