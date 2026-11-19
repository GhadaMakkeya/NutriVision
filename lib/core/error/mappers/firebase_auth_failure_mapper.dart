import 'package:firebase_auth/firebase_auth.dart';

import '../app_failure.dart';
import '../failure_code.dart';

abstract final class FirebaseAuthFailureMapper {
  static AppFailure map(FirebaseAuthException exception) {
    final code = switch (exception.code) {
      'email-already-in-use' => FailureCode.emailAlreadyInUse,

      'invalid-email' => FailureCode.invalidEmail,

      'weak-password' => FailureCode.weakPassword,

      'user-not-found' ||
      'wrong-password' ||
      'invalid-credential' => FailureCode.invalidCredentials,

      'too-many-requests' => FailureCode.rateLimited,

      'network-request-failed' => FailureCode.network,

      'requires-recent-login' => FailureCode.requiresRecentLogin,

      'user-disabled' => FailureCode.accountDisabled,

      'operation-not-allowed' => FailureCode.notConfigured,

      'user-token-expired' || 'invalid-user-token' => FailureCode.unauthorized,

      _ => FailureCode.unknown,
    };

    return AppFailure(
      code: code,
      debugDetails: 'FirebaseAuthException: ${exception.code}',
    );
  }
}
