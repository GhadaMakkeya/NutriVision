enum FailureCode {
  network,
  timeout,
  cancelled,
  unauthorized,
  forbidden,
  notFound,
  rateLimited,
  validation,
  payloadTooLarge,
  server,
  invalidResponse,
  notConfigured,
  invalidInput,
  unknown,
}

extension FailureCodeLocalization on FailureCode {
  String get messageKey => switch (this) {
        FailureCode.network => 'errors.network',
        FailureCode.timeout => 'errors.timeout',
        FailureCode.cancelled => 'errors.cancelled',
        FailureCode.unauthorized => 'errors.unauthorized',
        FailureCode.forbidden => 'errors.forbidden',
        FailureCode.notFound => 'errors.notFound',
        FailureCode.rateLimited => 'errors.rateLimited',
        FailureCode.validation => 'errors.validation',
        FailureCode.payloadTooLarge => 'errors.payloadTooLarge',
        FailureCode.server => 'errors.server',
        FailureCode.invalidResponse => 'errors.invalidResponse',
        FailureCode.notConfigured => 'errors.notConfigured',
        FailureCode.invalidInput => 'errors.invalidInput',
        FailureCode.unknown => 'errors.unknown',
      };
}