
import 'package:equatable/equatable.dart';

import 'failure_code.dart';

final class AppFailure extends Equatable {
  const AppFailure({
    required this.code,
    this.statusCode,
    this.retryAfter,
    this.debugDetails,
    this.customMessage,
  });

  final FailureCode code;
  final int? statusCode;

  /// Set when the server provides a Retry-After header.
  final Duration? retryAfter;

  /// Diagnostic information for logs only.
  /// Never expose this directly to users.
  final String? debugDetails;

  /// Optional user-facing message override (e.g. from webhook response).
  final String? customMessage;

  String get messageKey => code.messageKey;

  /// English fallback message.
  /// Prefer localization through messageKey in the presentation layer.
  String get message => switch (code) {
        // Network
        FailureCode.network =>
          'No internet connection. Please try again.',
        FailureCode.timeout =>
          'The request timed out. Please try again.',
        FailureCode.cancelled => 'Cancelled.',

        // HTTP
        FailureCode.unauthorized =>
          'Your session has expired. Please log in.',
        FailureCode.forbidden =>
          "You don't have permission to do that.",
        FailureCode.notFound =>
          "We couldn't find what you were looking for.",
        FailureCode.rateLimited =>
          'Too many attempts. Please wait and try again.',
        FailureCode.validation ||
        FailureCode.invalidInput =>
          'Please check your input.',
        FailureCode.mealImageRequired =>
          'Please select or take a meal photo first.',
        FailureCode.mealDescriptionRequired =>
          'Please describe your meal before analyzing.',
        FailureCode.payloadTooLarge => 'The file is too large.',
        FailureCode.server =>
          'Server error. Please try again later.',
        FailureCode.aiServiceUnavailable =>
          'The AI service is busy or failed to respond. Please try again in a moment.',

        // Response
        FailureCode.invalidResponse =>
          'Unexpected response from the server.',

        // Configuration
        FailureCode.notConfigured =>
          'This sign-in method is currently unavailable.',

        // Authentication
        FailureCode.emailAlreadyInUse =>
          'An account with this email already exists.',
        FailureCode.invalidEmail =>
          'Please enter a valid email address.',
        FailureCode.weakPassword =>
          'Please choose a stronger password.',
        FailureCode.invalidCredentials =>
          'Incorrect email or password.',
        FailureCode.authenticationFailed =>
          'Authentication failed. Please try again.',
        FailureCode.emailNotVerified =>
          'Please verify your email before continuing.',
        FailureCode.requiresRecentLogin =>
          'Please log in again to complete this action.',
        FailureCode.accountDisabled =>
          'This account has been disabled.',
        FailureCode.accountExistsWithDifferentCredential =>
          'An account already exists with a different sign-in method.',
        FailureCode.credentialAlreadyInUse =>
          'This sign-in credential is already associated with another account.',
        FailureCode.invalidVerificationCode =>
          'The verification code is invalid.',
        FailureCode.expiredActionCode =>
          'This verification link has expired.',

        // General
        FailureCode.unknown =>
          'Something went wrong. Please try again.',
      };

  @override
  List<Object?> get props => [
        code,
        statusCode,
        retryAfter,
        customMessage,
      ];

  @override
  String toString() {
    return 'AppFailure('
        'code: $code, '
        'statusCode: $statusCode'
        ')';
  }
}
