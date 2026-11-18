import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../../config/groq_config.dart';
import '../../error/app_failure.dart';

Dio createGroqDio() {
  final dio = Dio(
    BaseOptions(
      baseUrl: GroqConfig.baseUrl,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 45),
      sendTimeout: const Duration(seconds: 30),
      contentType: Headers.jsonContentType,
      responseType: ResponseType.json,
      headers: {Headers.acceptHeader: Headers.jsonContentType},
    ),
  );

  dio.interceptors.add(
    InterceptorsWrapper(
      onRequest: (options, handler) {
        final key = GroqConfig.apiKey.trim();
        if (key.isNotEmpty) options.headers['Authorization'] = 'Bearer $key';
        handler.next(options);
      },
    ),
  );

  dio.interceptors.add(GroqRetryInterceptor(dio));

  if (kDebugMode) {
    // No headers or bodies: they contain the API key and base64 images.
    dio.interceptors.add(LogInterceptor(
      request: false,
      requestHeader: false,
      requestBody: false,
      responseHeader: false,
      responseBody: false,
      error: true,
    ));
  }
  return dio;
}

/// Retries transient failures (connection problems, 429, 5xx) with backoff.
class GroqRetryInterceptor extends Interceptor {
  GroqRetryInterceptor(this._dio, {this.maxRetries = 2});

  final Dio _dio;
  final int maxRetries;

  static const _attemptKey = 'groq_retry_attempt';
  static const _maxWait = Duration(seconds: 5);

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final attempt = (err.requestOptions.extra[_attemptKey] as int?) ?? 0;
    if (attempt >= maxRetries || !_isRetryable(err)) {
      return handler.next(err);
    }

    final delay = AppFailure.parseRetryAfter(err.response) ??
        Duration(milliseconds: 600 * (1 << attempt));
    if (delay > _maxWait) return handler.next(err);

    await Future<void>.delayed(delay);
    err.requestOptions.extra[_attemptKey] = attempt + 1;

    try {
      handler.resolve(await _dio.fetch<dynamic>(err.requestOptions));
    } on DioException catch (e) {
      handler.next(e);
    }
  }

  bool _isRetryable(DioException e) {
    if (e.type == DioExceptionType.cancel) return false;
    if (e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.connectionError) {
      return true;
    }
    final status = e.response?.statusCode;
    return status == 429 || status == 500 || status == 502 ||
        status == 503 || status == 504;
  }
}