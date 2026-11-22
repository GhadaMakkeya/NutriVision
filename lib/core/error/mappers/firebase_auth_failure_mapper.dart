
import 'package:firebase_auth/firebase_auth.dart';

import '../app_failure.dart';
import '../failure_code.dart';

abstract final class FirebaseAuthFailureMapper {
  static AppFailure map(FirebaseAuthException exception) {
    final code = switch (exception.code) {
      // Registration
      'email-already-in-use' => FailureCode.emailAlreadyInUse,
      'invalid-email' => FailureCode.invalidEmail,
      'weak-password' => FailureCode.weakPassword,

      // Login
      'user-not-found' || 'wrong-password' =>
        FailureCode.invalidCredentials,

      'invalid-credential' => FailureCode.authenticationFailed,

      // Multiple providers
      'account-exists-with-different-credential' =>
        FailureCode.accountExistsWithDifferentCredential,
      'credential-already-in-use' =>
        FailureCode.credentialAlreadyInUse,

      // Verification
      'invalid-verification-code' ||
      'invalid-verification-id' =>
        FailureCode.invalidVerificationCode,
      'expired-action-code' => FailureCode.expiredActionCode,

      // General authentication
      'too-many-requests' => FailureCode.rateLimited,
      'network-request-failed' => FailureCode.network,
      'requires-recent-login' => FailureCode.requiresRecentLogin,
      'user-disabled' => FailureCode.accountDisabled,

      'operation-not-allowed' ||
      'app-not-authorized' ||
      'unauthorized-domain' =>
        FailureCode.notConfigured,

      'user-token-expired' ||
      'invalid-user-token' =>
        FailureCode.unauthorized,

      _ => FailureCode.unknown,
    };

    return AppFailure(
      code: code,
      debugDetails: 'FirebaseAuthException: ${exception.code}',
    );
  }
}
