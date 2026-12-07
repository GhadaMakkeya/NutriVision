import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:mime/mime.dart';
import 'package:nutrivision/core/config/app_config.dart';
import 'package:nutrivision/core/error/failure_code.dart';
import '../models/meal_analysis.dart';

class MealAnalysisException implements Exception {
  const MealAnalysisException({
    required this.code,
    this.serverMessage,
    this.statusCode,
  });

  final FailureCode code;
  final String? serverMessage;
  final int? statusCode;

  @override
  String toString() =>
      'MealAnalysisException($code, statusCode: $statusCode, serverMessage: $serverMessage)';
}

class MealAnalysisService {
  MealAnalysisService({Dio? dio})
      : _dio = dio ??
            Dio(
              BaseOptions(
                connectTimeout: const Duration(seconds: 60),
                sendTimeout: const Duration(seconds: 60),
                receiveTimeout: const Duration(seconds: 60),
                headers: const {'Content-Type': 'application/json'},
                responseType: ResponseType.json,
              ),
            );

  final Dio _dio;

  Future<MealAnalysis> analyze({
    String? description,
    File? image,
  }) async {
    final trimmedDescription = description?.trim();
    final hasDescription =
        trimmedDescription != null && trimmedDescription.isNotEmpty;
    final hasImage = image != null;

    if (!hasDescription && !hasImage) {
      throw const MealAnalysisException(code: FailureCode.invalidInput);
    }
    if (hasDescription && hasImage) {
      throw const MealAnalysisException(code: FailureCode.invalidInput);
    }

    final body = <String, dynamic>{};
    if (hasDescription) {
      body['description'] = trimmedDescription;
    } else if (hasImage) {
      final bytes = await image.readAsBytes();
      body['image_base64'] = base64Encode(bytes);
      body['image_mime'] = lookupMimeType(image.path) ?? 'image/jpeg';
    }

    try {
      final response = await _dio.post<dynamic>(
        analyzeMealUrl,
        data: body,
      );

      final data = _decodeResponseMap(response.data);
      if (data['success'] != true) {
        final serverMessage = _extractErrorMessage(data);
        throw MealAnalysisException(
          code: FailureCode.invalidResponse,
          serverMessage: serverMessage,
          statusCode: response.statusCode,
        );
      }

      final mealRaw = data['meal'];
      final mealMap =
          mealRaw is Map ? Map<String, dynamic>.from(mealRaw) : data;

      return MealAnalysis.fromJson(mealMap);
    } on MealAnalysisException {
      rethrow;
    } on DioException catch (e) {
      throw _mapDioException(e);
    } on FormatException {
      throw const MealAnalysisException(code: FailureCode.invalidResponse);
    } catch (_) {
      throw const MealAnalysisException(code: FailureCode.unknown);
    }
  }

  Map<String, dynamic> _decodeResponseMap(dynamic rawData) {
    if (rawData is Map) {
      return Map<String, dynamic>.from(rawData);
    }
    if (rawData is String && rawData.trim().isNotEmpty) {
      final decoded = jsonDecode(rawData);
      if (decoded is Map) {
        return Map<String, dynamic>.from(decoded);
      }
    }
    throw const FormatException('Expected JSON object response');
  }

  String? _extractErrorMessage(dynamic rawData) {
    try {
      final map = rawData is Map
          ? Map<String, dynamic>.from(rawData)
          : (rawData is String && rawData.trim().isNotEmpty
              ? Map<String, dynamic>.from(jsonDecode(rawData) as Map)
              : null);
      final msg = map?['message']?.toString().trim();
      if (msg != null && msg.isNotEmpty) return msg;
    } catch (_) {
      // Ignore malformed error body.
    }
    return null;
  }

  MealAnalysisException _mapDioException(DioException e) {
    final statusCode = e.response?.statusCode;

    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return MealAnalysisException(
          code: FailureCode.timeout,
          statusCode: statusCode,
        );
      case DioExceptionType.connectionError:
      case DioExceptionType.badCertificate:
        return MealAnalysisException(
          code: FailureCode.network,
          statusCode: statusCode,
        );
      case DioExceptionType.cancel:
        return MealAnalysisException(
          code: FailureCode.cancelled,
          statusCode: statusCode,
        );
      case DioExceptionType.badResponse:
        final serverMessage = _extractErrorMessage(e.response?.data);
        return MealAnalysisException(
          code: _mapStatusCode(statusCode),
          serverMessage: serverMessage,
          statusCode: statusCode,
        );
      case DioExceptionType.unknown:
        if (e.error is SocketException) {
          return MealAnalysisException(
            code: FailureCode.network,
            statusCode: statusCode,
          );
        }
        return MealAnalysisException(
          code: FailureCode.unknown,
          statusCode: statusCode,
        );
      case DioExceptionType.transformTimeout:
        return MealAnalysisException(
          code: FailureCode.unknown,
          statusCode: statusCode,
        );
    }
  }

  FailureCode _mapStatusCode(int? statusCode) {
    if (statusCode == null) return FailureCode.invalidResponse;
    return switch (statusCode) {
      400 || 422 => FailureCode.validation,
      401 => FailureCode.unauthorized,
      403 => FailureCode.forbidden,
      404 => FailureCode.notFound,
      413 => FailureCode.payloadTooLarge,
      429 => FailureCode.rateLimited,
      502 || 503 || 504 => FailureCode.aiServiceUnavailable,
      >= 500 && < 600 => FailureCode.server,
      _ => FailureCode.unknown,
    };
  }
}
