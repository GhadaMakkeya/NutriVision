import 'package:google_sign_in/google_sign_in.dart';
import 'package:nutrivision/core/error/app_failure.dart';
import 'package:nutrivision/core/error/failure_code.dart';

abstract final class GoogleSignInFailureMapper {
  static AppFailure map(GoogleSignInException exception) {
    final code = switch (exception.code) {
      GoogleSignInExceptionCode.canceled =>
        FailureCode.cancelled,

      GoogleSignInExceptionCode.clientConfigurationError ||
      GoogleSignInExceptionCode.providerConfigurationError =>
        FailureCode.notConfigured,

      GoogleSignInExceptionCode.userMismatch =>
        FailureCode.invalidCredentials,

      GoogleSignInExceptionCode.interrupted ||
      GoogleSignInExceptionCode.uiUnavailable =>
        FailureCode.unknown,

      _ => FailureCode.unknown,
    };

    return AppFailure(
      code: code,
      debugDetails: 'GoogleSignInException: ${exception.code.name}',
    );
  }
}