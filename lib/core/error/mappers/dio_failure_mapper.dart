import 'dart:io';

import 'package:dio/dio.dart';

import '../app_failure.dart';
import '../failure_code.dart';

abstract final class DioFailureMapper {
  static AppFailure map(DioException exception) {
    final statusCode = exception.response?.statusCode;

    final code = exception.error is FormatException
        ? FailureCode.invalidResponse
        : switch (exception.type) {
            DioExceptionType.connectionTimeout ||
            DioExceptionType.sendTimeout ||
            DioExceptionType.receiveTimeout =>
              FailureCode.timeout,

            DioExceptionType.transformTimeout =>
              FailureCode.unknown,

            DioExceptionType.connectionError ||
            DioExceptionType.badCertificate =>
              FailureCode.network,

            DioExceptionType.cancel =>
              FailureCode.cancelled,

            DioExceptionType.badResponse =>
              _mapStatusCode(statusCode),

            DioExceptionType.unknown =>
              exception.error is SocketException
                  ? FailureCode.network
                  : FailureCode.unknown,
          };

    return AppFailure(
      code: code,
      statusCode: statusCode,
      retryAfter: parseRetryAfter(exception.response),
      debugDetails: _buildDebugDetails(exception, statusCode),
    );
  }

  static FailureCode _mapStatusCode(int? statusCode) {
    if (statusCode == null) {
      return FailureCode.invalidResponse;
    }

    return switch (statusCode) {
      400 || 422 => FailureCode.validation,
      401 => FailureCode.unauthorized,
      403 => FailureCode.forbidden,
      404 => FailureCode.notFound,
      408 => FailureCode.server,
      413 => FailureCode.payloadTooLarge,
      429 => FailureCode.rateLimited,
      502 || 503 || 504 => FailureCode.aiServiceUnavailable,
      >= 500 && < 600 => FailureCode.server,
      _ => FailureCode.unknown,
    };
  }

  static Duration? parseRetryAfter(Response<dynamic>? response) {
    final raw = response?.headers.value('retry-after');

    if (raw == null) return null;

    final seconds = double.tryParse(raw);

    if (seconds == null || !seconds.isFinite || seconds < 0) {
      return null;
    }

    return Duration(
      milliseconds: (seconds * 1000).round(),
    );
  }

  static String _buildDebugDetails(
    DioException exception,
    int? statusCode,
  ) {
    final buffer = StringBuffer(
      'DioException: ${exception.type.name}',
    );

    if (statusCode != null) {
      buffer.write(', HTTP $statusCode');
    }

    return buffer.toString();
  }
}
