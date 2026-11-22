import 'package:nutrivision/core/error/app_failure.dart';
import 'package:nutrivision/core/error/failure_code.dart';

abstract final class AuthFailureMessage {
  static String from(AppFailure failure) => switch (failure.code) {
        FailureCode.network => 'Check your internet connection and try again.',
        FailureCode.timeout => 'The request timed out. Please try again.',
        FailureCode.cancelled => 'Sign-in was cancelled.',
        FailureCode.unauthorized || FailureCode.invalidCredentials =>
          'The email or password is incorrect.',
        FailureCode.emailNotVerified =>
          'Please verify your email before signing in.',
        FailureCode.forbidden => 'You do not have permission to do that.',
        FailureCode.notFound => 'The requested account could not be found.',
        FailureCode.rateLimited =>
          'Too many attempts. Please try again later.',
        FailureCode.validation || FailureCode.invalidInput =>
          'Check the information you entered and try again.',
        FailureCode.payloadTooLarge => 'The submitted information is too large.',
        FailureCode.server => 'The service is unavailable. Please try again.',
        FailureCode.invalidResponse =>
          'We could not complete the request. Please try again.',
        FailureCode.notConfigured =>
          'This sign-in method is not available right now.',
        FailureCode.emailAlreadyInUse =>
          'An account already exists for this email.',
        FailureCode.invalidEmail => 'Enter a valid email address.',
        FailureCode.weakPassword => 'Choose a stronger password.',
        FailureCode.requiresRecentLogin =>
          'Please sign in again before trying that.',
        FailureCode.accountDisabled =>
          'This account has been disabled. Contact support.',
        FailureCode.unknown => 'Something went wrong. Please try again.',
      };
}
