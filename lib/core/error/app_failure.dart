import 'failure_code.dart';

class AppFailure {
  const AppFailure({
    required this.code,
    this.statusCode,
    this.retryAfter,
    this.debugDetails,
  });

  final FailureCode code;
  final int? statusCode;

  /// Set when the server provides a Retry-After header.
  final Duration? retryAfter;

  /// Diagnostic information for logs only.
  /// Never expose this directly to users.
  final String? debugDetails;

  String get messageKey => code.messageKey;

  /// User-facing text. Never exposes [debugDetails].
  String get message => switch (code) {
        // Network
        FailureCode.network => 'No internet connection. Please try again.',
        FailureCode.timeout => 'The request timed out. Please try again.',
        FailureCode.cancelled => 'Cancelled.',

        // HTTP
        FailureCode.unauthorized => 'Your session has expired. Please log in.',
        FailureCode.forbidden => "You don't have permission to do that.",
        FailureCode.notFound => "We couldn't find what you were looking for.",
        FailureCode.rateLimited =>
          'Too many attempts. Please wait and try again.',
        FailureCode.validation ||
        FailureCode.invalidInput =>
          'Please check your input.',
        FailureCode.payloadTooLarge => 'The file is too large.',
        FailureCode.server => 'Server error. Please try again later.',

        // Response
        FailureCode.invalidResponse => 'Unexpected response from the server.',

        // Configuration
        FailureCode.notConfigured =>
          'This sign-in method is currently unavailable.',

        // Firebase Authentication
        FailureCode.emailAlreadyInUse =>
          'An account with this email already exists.',
        FailureCode.invalidEmail => 'Please enter a valid email address.',
        FailureCode.weakPassword => 'Please choose a stronger password.',
        FailureCode.invalidCredentials => 'Incorrect email or password.',
        FailureCode.emailNotVerified =>
          'Please verify your email before continuing.',
        FailureCode.requiresRecentLogin =>
          'Please log in again to complete this action.',
        FailureCode.accountDisabled => 'This account has been disabled.',

        // General
        FailureCode.unknown => 'Something went wrong. Please try again.',
      };

  @override
  String toString() {
    return 'AppFailure('
        'code: $code, '
        'statusCode: $statusCode, '
        'debugDetails: $debugDetails'
        ')';
  }
}