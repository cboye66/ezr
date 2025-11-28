/// Exception class for handling various errors.
class EasyRExceptions implements Exception {
  /// The associated error message.
  final String message;

  /// Default constructor with a generic error message.
  const EasyRExceptions([this.message = 'An unexpected error occurred. Please try again.']);

  /// Create an authentication exception from a Firebase authentication exception code.
  factory EasyRExceptions.fromCode(String code) {
    switch (code) {
      case 'email-already-in-use':
        return const EasyRExceptions('The email address is already registered. Please use a different email.');
      case 'invalid-email':
        return const EasyRExceptions('The email address provided is invalid. Please enter a valid email.');
      case 'weak-password':
        return const EasyRExceptions('The password is too weak. Please choose a stronger password.');
      case 'user-disabled':
        return const EasyRExceptions('This user account has been disabled. Please contact support for assistance.');
      case 'user-not-found':
        return const EasyRExceptions('Invalid login details. User not found.');
      case 'wrong-password':
        return const EasyRExceptions('Incorrect password. Please check your password and try again.');
      case 'INVALID_LOGIN_CREDENTIALS':
        return const EasyRExceptions('Invalid login credentials. Please double-check your information.');
      case 'too-many-requests':
        return const EasyRExceptions('Too many requests. Please try again later.');
      case 'invalid-argument':
        return const EasyRExceptions('Invalid argument provided to the authentication method.');
      case 'invalid-password':
        return const EasyRExceptions('Incorrect password. Please try again.');
      case 'invalid-phone-number':
        return const EasyRExceptions('The provided phone number is invalid.');
      case 'operation-not-allowed':
        return const EasyRExceptions('The sign-in provider is disabled for your Firebase project.');
      case 'session-cookie-expired':
        return const EasyRExceptions('The Firebase session cookie has expired. Please sign in again.');
      case 'uid-already-exists':
        return const EasyRExceptions('The provided user ID is already in use by another user.');
      case 'sign_in_failed':
        return const EasyRExceptions('Sign-in failed. Please try again.');
      case 'network-request-failed':
        return const EasyRExceptions('Network request failed. Please check your internet connection.');
      case 'internal-error':
        return const EasyRExceptions('Internal error. Please try again later.');
      case 'invalid-verification-code':
        return const EasyRExceptions('Invalid verification code. Please enter a valid code.');
      case 'invalid-verification-id':
        return const EasyRExceptions('Invalid verification ID. Please request a new verification code.');
      case 'quota-exceeded':
        return const EasyRExceptions('Quota exceeded. Please try again later.');
      default:
        return const EasyRExceptions();
    }
  }
}
