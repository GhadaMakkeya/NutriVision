import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:mime/mime.dart';
import 'package:nutrivision/core/config/app_config.dart';
import '../models/meal_analysis.dart';

class MealAnalysisException implements Exception {
  const MealAnalysisException(this.message, {this.statusCode});

  final String message;
  final int? statusCode;

  @override
  String toString() => 'MealAnalysisException($statusCode): $message';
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
    final body = <String, dynamic>{};

    final trimmedDescription = description?.trim();
    if (trimmedDescription != null && trimmedDescription.isNotEmpty) {
      body['description'] = trimmedDescription;
    }

    if (image != null) {
      final bytes = await image.readAsBytes();
      body['image_base64'] = base64Encode(bytes);
      body['image_mime'] = lookupMimeType(image.path) ?? 'image/jpeg';
    }

    if (body.isEmpty) {
      throw const MealAnalysisException('Describe your meal or add a photo');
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
          serverMessage ?? 'Could not analyze this meal. Please try again.',
          statusCode: response.statusCode,
        );
      }

      final mealRaw = data['meal'];
      final mealMap = mealRaw is Map
          ? Map<String, dynamic>.from(mealRaw)
          : data;

      return MealAnalysis.fromJson(mealMap);
    } on MealAnalysisException {
      rethrow;
    } on DioException catch (e) {
      throw _mapDioException(e);
    } on FormatException {
      throw const MealAnalysisException(
        'Unexpected response from the server. Please try again.',
      );
    } catch (_) {
      throw const MealAnalysisException(
        'Something went wrong. Please try again.',
      );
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
      // Ignore malformed error body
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
          'Request timed out. Please try again.',
          statusCode: statusCode,
        );
      case DioExceptionType.connectionError:
      case DioExceptionType.badCertificate:
        return MealAnalysisException(
          'No internet connection. Please check your network and try again.',
          statusCode: statusCode,
        );
      case DioExceptionType.cancel:
        return MealAnalysisException(
          'Request was cancelled.',
          statusCode: statusCode,
        );
      case DioExceptionType.badResponse:
        final serverMessage = _extractErrorMessage(e.response?.data);
        if (serverMessage != null) {
          return MealAnalysisException(serverMessage, statusCode: statusCode);
        }
        if (statusCode == 400) {
          return const MealAnalysisException(
            'Describe your meal or add a photo',
            statusCode: 400,
          );
        }
        if (statusCode != null && statusCode >= 500) {
          return MealAnalysisException(
            'Server is temporarily unavailable. Please try again.',
            statusCode: statusCode,
          );
        }
        return MealAnalysisException(
          'Request failed. Please try again.',
          statusCode: statusCode,
        );
      case DioExceptionType.unknown:
      case DioExceptionType.transformTimeout:
        return MealAnalysisException(
          'Something went wrong. Please try again.',
          statusCode: statusCode,
        );
    }
  }
}
