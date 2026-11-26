import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../../config/meal_api_config.dart';

abstract final class MealApiDioFactory {
  static Dio create() {
    final dio = Dio(
      BaseOptions(
        baseUrl: MealApiConfig.baseUrl,
        connectTimeout: const Duration(seconds: 15),
        sendTimeout: const Duration(seconds: 60),
        receiveTimeout: const Duration(seconds: 300),
        responseType: ResponseType.json,
      ),
    );

    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          final appKey = MealApiConfig.appKey.trim();

          if (appKey.isNotEmpty) {
            options.headers[MealApiConfig.appKeyHeader] = appKey;
          }

          handler.next(options);
        },
      ),
    );

    if (kDebugMode) {
      // Custom logger to only log method, URL, and status code.
      // Never print image bytes/multipart body or X-App-Key header values.
      // Also logs effective timeout values and elapsed time for diagnosis.
      dio.interceptors.add(
        InterceptorsWrapper(
          onRequest: (options, handler) {
            debugPrint('[MealApi] Request: ${options.method} ${options.uri}');
            // DIAGNOSTIC – remove once timeout issue is confirmed resolved.
            debugPrint(
              '[MealApi][DIAG] Effective timeouts → '
              'connect=${options.connectTimeout?.inMilliseconds}ms '
              'send=${options.sendTimeout?.inMilliseconds}ms '
              'receive=${options.receiveTimeout?.inMilliseconds}ms',
            );
            options.extra['_mealApiStartMs'] =
                DateTime.now().millisecondsSinceEpoch;
            handler.next(options);
          },
          onResponse: (response, handler) {
            final startMs =
                response.requestOptions.extra['_mealApiStartMs'] as int?;
            final elapsedMs = startMs != null
                ? DateTime.now().millisecondsSinceEpoch - startMs
                : null;
            debugPrint(
              '[MealApi] Response: ${response.statusCode} ${response.requestOptions.uri}'
              '${elapsedMs != null ? " elapsed=${elapsedMs}ms" : ""}',
            );
            handler.next(response);
          },
          onError: (error, handler) {
            final startMs =
                error.requestOptions.extra['_mealApiStartMs'] as int?;
            final elapsedMs = startMs != null
                ? DateTime.now().millisecondsSinceEpoch - startMs
                : null;
            final responseBody = _formatResponseData(error.response?.data);
            debugPrint(
              '[MealApi] Error: status=${error.response?.statusCode} '
              '${error.requestOptions.uri} - type=${error.type.name}'
              '${elapsedMs != null ? " elapsed=${elapsedMs}ms" : ""}'
              '${responseBody != null ? " data=$responseBody" : ""}',
            );
            handler.next(error);
          },
        ),
      );
    }

    return dio;
  }

  static String? _formatResponseData(
    dynamic data, {
    int maxLength = 2000,
  }) {
    if (data == null) return null;
    final text = data is String ? data : data.toString();
    if (text.length <= maxLength) return text;
    return '${text.substring(0, maxLength)}... (truncated)';
  }
}
