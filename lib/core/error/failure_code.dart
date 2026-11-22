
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

  // Response
  invalidResponse,

  // Configuration and input
  notConfigured,
  invalidInput,

  // Firebase Authentication
  emailAlreadyInUse,
  invalidEmail,
  weakPassword,
  invalidCredentials,
  emailNotVerified,
  requiresRecentLogin,
  accountDisabled,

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

        // Response
        FailureCode.invalidResponse => 'errors.invalidResponse',

        // Configuration and input
        FailureCode.notConfigured => 'errors.notConfigured',
        FailureCode.invalidInput => 'errors.invalidInput',

        // Firebase Authentication
        FailureCode.emailAlreadyInUse => 'errors.emailAlreadyInUse',
        FailureCode.invalidEmail => 'errors.invalidEmail',
        FailureCode.weakPassword => 'errors.weakPassword',
        FailureCode.invalidCredentials => 'errors.invalidCredentials',
        FailureCode.emailNotVerified => 'errors.emailNotVerified',
        FailureCode.requiresRecentLogin => 'errors.requiresRecentLogin',
        FailureCode.accountDisabled => 'errors.accountDisabled',

        // General
        FailureCode.unknown => 'errors.unknown',
      };
}
