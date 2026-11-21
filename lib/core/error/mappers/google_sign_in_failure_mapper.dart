import 'package:google_sign_in/google_sign_in.dart';

import '../app_failure.dart';
import '../failure_code.dart';

abstract final class GoogleSignInFailureMapper {
  static AppFailure map(GoogleSignInException exception) {
    final code = switch (exception.code.name) {
      'canceled' => FailureCode.cancelled,
      'clientConfigurationError' || 'providerConfigurationError' =>
        FailureCode.notConfigured,
      'userMismatch' => FailureCode.invalidCredentials,
      _ => FailureCode.unknown,
    };

    return AppFailure(
      code: code,
      debugDetails: 'GoogleSignInException: ${exception.code.name}'
          '${exception.description == null ? '' : ' (${exception.description})'}',
    );
  }
}
