import 'package:nutrivision/core/error/failure_code.dart';
import 'package:nutrivision/generated/l10n.dart';

extension FailureCodeLocalization on FailureCode {
  String localizedMessage(S strings) => switch (this) {
    FailureCode.network => strings.errorNetwork,
    FailureCode.timeout => strings.errorTimeout,
    FailureCode.cancelled => strings.errorCancelled,
    FailureCode.unauthorized => strings.errorUnauthorized,
    FailureCode.forbidden => strings.errorForbidden,
    FailureCode.notFound => strings.errorNotFound,
    FailureCode.rateLimited => strings.errorRateLimited,
    FailureCode.validation => strings.errorValidation,
    FailureCode.payloadTooLarge => strings.errorPayloadTooLarge,
    FailureCode.server => strings.errorServer,
    FailureCode.aiServiceUnavailable => strings.errorAiServiceUnavailable,
    FailureCode.invalidResponse => strings.errorInvalidResponse,
    FailureCode.notConfigured => strings.errorNotConfigured,
    FailureCode.invalidInput => strings.errorInvalidInput,
    FailureCode.mealImageRequired => strings.errorMealImageRequired,
    FailureCode.mealDescriptionRequired => strings.errorMealDescriptionRequired,
    FailureCode.emailAlreadyInUse => strings.errorEmailAlreadyInUse,
    FailureCode.invalidEmail => strings.errorInvalidEmail,
    FailureCode.weakPassword => strings.errorWeakPassword,
    FailureCode.invalidCredentials => strings.errorInvalidCredentials,
    FailureCode.authenticationFailed => strings.errorAuthenticationFailed,
    FailureCode.emailNotVerified => strings.errorEmailNotVerified,
    FailureCode.requiresRecentLogin => strings.errorRequiresRecentLogin,
    FailureCode.accountDisabled => strings.errorAccountDisabled,
    FailureCode.accountExistsWithDifferentCredential =>
      strings.errorAccountExistsWithDifferentCredential,
    FailureCode.credentialAlreadyInUse => strings.errorCredentialAlreadyInUse,
    FailureCode.invalidVerificationCode => strings.errorInvalidVerificationCode,
    FailureCode.expiredActionCode => strings.errorExpiredActionCode,
    FailureCode.unknown => strings.errorUnknown,
  };
}
