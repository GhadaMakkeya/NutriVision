
import 'failure_code.dart';

class AppFailure {
  const AppFailure({
    required this.code,
    this.statusCode,
    this.retryAfter,
    this.debugDetails,
  });

  final FailureCode code;
  final int? statusCode;

  /// Set when the server provides a Retry-After header.
  final Duration? retryAfter;

  /// Diagnostic information for logs only.
  /// Never expose this directly to users.
  final String? debugDetails;

  String get messageKey => code.messageKey;

  @override
  String toString() {
    return 'AppFailure('
        'code: $code, '
        'statusCode: $statusCode, '
        'debugDetails: $debugDetails'
        ')';
  }
}
