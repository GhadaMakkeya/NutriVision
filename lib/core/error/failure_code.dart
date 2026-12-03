
enum FailureCode {
  // Network
  network,
  timeout,
  cancelled,

  // HTTP
  unauthorized,
  forbidden,
  notFound,
  rateLimited,
  validation,
  payloadTooLarge,
  server,
  aiServiceUnavailable,

  // Response
  invalidResponse,

  // Configuration and input
  notConfigured,
  invalidInput,
  mealImageRequired,
  mealDescriptionRequired,

  // Authentication
  emailAlreadyInUse,
  invalidEmail,
  weakPassword,
  invalidCredentials,
  authenticationFailed,
  emailNotVerified,
  requiresRecentLogin,
  accountDisabled,
  accountExistsWithDifferentCredential,
  credentialAlreadyInUse,
  invalidVerificationCode,
  expiredActionCode,

  // General
  unknown,
}

extension FailureCodeMessageKey on FailureCode {
  String get messageKey => switch (this) {
        // Network
        FailureCode.network => 'errors.network',
        FailureCode.timeout => 'errors.timeout',
        FailureCode.cancelled => 'errors.cancelled',

        // HTTP
        FailureCode.unauthorized => 'errors.unauthorized',
        FailureCode.forbidden => 'errors.forbidden',
        FailureCode.notFound => 'errors.notFound',
        FailureCode.rateLimited => 'errors.rateLimited',
        FailureCode.validation => 'errors.validation',
        FailureCode.payloadTooLarge => 'errors.payloadTooLarge',
        FailureCode.server => 'errors.server',
        FailureCode.aiServiceUnavailable => 'errors.aiServiceUnavailable',

        // Response
        FailureCode.invalidResponse => 'errors.invalidResponse',

        // Configuration and input
        FailureCode.notConfigured => 'errors.notConfigured',
        FailureCode.invalidInput => 'errors.invalidInput',
        FailureCode.mealImageRequired => 'errors.mealImageRequired',
        FailureCode.mealDescriptionRequired => 'errors.mealDescriptionRequired',

        // Authentication
        FailureCode.emailAlreadyInUse => 'errors.emailAlreadyInUse',
        FailureCode.invalidEmail => 'errors.invalidEmail',
        FailureCode.weakPassword => 'errors.weakPassword',
        FailureCode.invalidCredentials => 'errors.invalidCredentials',
        FailureCode.authenticationFailed =>
          'errors.authenticationFailed',
        FailureCode.emailNotVerified => 'errors.emailNotVerified',
        FailureCode.requiresRecentLogin => 'errors.requiresRecentLogin',
        FailureCode.accountDisabled => 'errors.accountDisabled',
        FailureCode.accountExistsWithDifferentCredential =>
          'errors.accountExistsWithDifferentCredential',
        FailureCode.credentialAlreadyInUse =>
          'errors.credentialAlreadyInUse',
        FailureCode.invalidVerificationCode =>
          'errors.invalidVerificationCode',
        FailureCode.expiredActionCode => 'errors.expiredActionCode',

        // General
        FailureCode.unknown => 'errors.unknown',
      };
}
