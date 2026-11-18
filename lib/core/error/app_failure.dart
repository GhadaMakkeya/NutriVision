import 'package:dio/dio.dart';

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

  /// Set when the server sends a Retry-After header (usually on 429).
  final Duration? retryAfter;

  /// Safe diagnostic text for logs only. Never contains request bodies or keys.
  final String? debugDetails;

  String get messageKey => code.messageKey;

  factory AppFailure.fromDio(DioException exception) {
    final statusCode = exception.response?.statusCode;

    final code = exception.error is FormatException
        ? FailureCode.invalidResponse
        : switch(exception.type) {
            DioExceptionType.connectionTimeout ||
            DioExceptionType.sendTimeout ||
            DioExceptionType.receiveTimeout =>
              FailureCode.timeout,
            DioExceptionType.connectionError ||
            DioExceptionType.badCertificate =>
              FailureCode.network,
            DioExceptionType.cancel => FailureCode.cancelled,
            DioExceptionType.badResponse => _fromStatus(statusCode),
            DioExceptionType.unknown => FailureCode.unknown,
          // TODO: Handle this case.
          DioExceptionType.transformTimeout => throw UnimplementedError(),
          };

    return AppFailure(
      code: code,
      statusCode: statusCode,
      retryAfter: parseRetryAfter(exception.response),
      debugDetails: _details(exception, statusCode),
    );
  }

  static FailureCode _fromStatus(int? status) {
    if (status == null) return FailureCode.invalidResponse;
    return switch (status) {
      400 || 422 => FailureCode.validation,
      401 => FailureCode.unauthorized,
      403 => FailureCode.forbidden,
      404 => FailureCode.notFound,
      413 => FailureCode.payloadTooLarge,
      429 => FailureCode.rateLimited,
      >= 500 => FailureCode.server,
      _ => FailureCode.unknown,
    };
  }

  static Duration? parseRetryAfter(Response<dynamic>? response) {
    final raw = response?.headers.value('retry-after');
    final seconds = raw == null ? null : double.tryParse(raw);
    if (seconds == null || seconds < 0) return null;
    return Duration(milliseconds: (seconds * 1000).round());
  }

  /// Groq errors look like {"error": {"message": "...", "type": "..."}}.
  static String _details(DioException e, int? status) {
    final buffer = StringBuffer('Dio ${e.type.name}');
    if (status != null) buffer.write(', HTTP $status');
    final data = e.response?.data;
    final error = data is Map ? data['error'] : null;
    final message = error is Map ? error['message'] : null;
    if (message is String && message.isNotEmpty) {
      buffer.write(': ${message.length > 200 ? message.substring(0, 200) : message}');
    }
    return buffer.toString();
  }

  @override
  String toString() => 'AppFailure($code, status: $statusCode, $debugDetails)';
}