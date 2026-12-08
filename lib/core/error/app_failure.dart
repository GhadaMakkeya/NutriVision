
import 'package:equatable/equatable.dart';

import 'failure_code.dart';

final class AppFailure extends Equatable {
  const AppFailure({
    required this.code,
    this.statusCode,
    this.retryAfter,
    this.debugDetails,
    this.customMessage,
  });

  final FailureCode code;
  final int? statusCode;

  /// Set when the server provides a Retry-After header.
  final Duration? retryAfter;

  /// Diagnostic information for logs only.
  /// Never expose this directly to users.
  final String? debugDetails;

  /// Optional user-facing message override (e.g. from webhook response).
  final String? customMessage;


  @override
  List<Object?> get props => [
        code,
        statusCode,
        retryAfter,
        customMessage,
      ];

  @override
  String toString() {
    return 'AppFailure('
        'code: $code, '
        'statusCode: $statusCode'
        ')';
  }
}
