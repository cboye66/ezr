/// Custom exception class to handle various format-related errors.
class EasyRFormatException implements Exception {
  /// The associated error message.
  final String message;

  /// Default constructor with a generic error message.
  const EasyRFormatException([this.message = 'An unexpected format error occurred. Please check your input.']);

  /// Create a format exception from a specific error message.
  factory EasyRFormatException.fromMessage(String message) {
    return EasyRFormatException(message);
  }

  /// Get the corresponding error message.
  String get formattedMessage => message;

  /// Create a format exception from a specific error code.
  factory EasyRFormatException.fromCode(String code) {
    switch (code) {
      case 'invalid-email-format':
        return const EasyRFormatException('The email address format is invalid. Please enter a valid email.');
      case 'invalid-phone-number-format':
        return const EasyRFormatException('The provided phone number format is invalid. Please enter a valid number.');
      case 'invalid-date-format':
        return const EasyRFormatException('The date format is invalid. Please enter a valid date.');
      case 'invalid-url-format':
        return const EasyRFormatException('The URL format is invalid. Please enter a valid URL.');
      case 'invalid-credit-card-format':
        return const EasyRFormatException('The credit card format is invalid. Please enter a valid credit card number.');
      case 'invalid-numeric-format':
        return const EasyRFormatException('The input should be a valid numeric format.');
    // Add more cases as needed...
      default:
        return const EasyRFormatException();
    }
  }
}