import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:mime/mime.dart';
import 'package:nutrivision/core/config/app_config.dart';
import 'package:nutrivision/core/error/failure_code.dart';
import 'package:nutrivision/core/error/mappers/dio_failure_mapper.dart';
import 'package:nutrivision/features/dietary_preferences/data/repos/dietary_preferences_store.dart';
import 'package:nutrivision/features/healthy_alternatives/data/models/alternative_suggestion.dart';

import '../models/meal_analysis.dart';

const int _maxImageBase64Chars = 4 * 1024 * 1024;
const Set<String> _supportedImageMimes = {
  'image/jpeg',
  'image/png',
  'image/webp',
};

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
  MealAnalysisService({Dio? dio, this.preferencesStore})
    : _dio =
          dio ??
          Dio(
            BaseOptions(
              baseUrl: aiWorkflowBaseUrl,
              connectTimeout: const Duration(seconds: 30),
              sendTimeout: const Duration(seconds: 70),
              receiveTimeout: const Duration(seconds: 70),
              validateStatus: (_) => true,
              responseType: ResponseType.json,
            ),
          );

  final Dio _dio;
  final DietaryPreferencesStore? preferencesStore;

  Future<MealAnalysis> analyze({String? description, File? image}) async {
    final trimmedDescription = description?.trim();
    final hasDescription =
        trimmedDescription != null && trimmedDescription.isNotEmpty;
    final hasImage = image != null;

    if (hasDescription == hasImage) {
      throw const MealAnalysisException(code: FailureCode.invalidInput);
    }

    final preferences = await _preferencesPayload();
    final Map<String, dynamic> requestBody;
    if (hasDescription) {
      requestBody = {
        'description': trimmedDescription,
        ...?_optionalPreferences(preferences),
      };
    } else {
      requestBody = await _imageRequestBody(image!);
      requestBody.addAll(
        _optionalPreferences(preferences) ?? const <String, dynamic>{},
      );
    }

    final response = await _postJson(aiWorkflowPath, requestBody);
    final meal = response['meal'];
    if (meal is! Map) {
      throw const MealAnalysisException(code: FailureCode.invalidResponse);
    }
    return MealAnalysis.fromJson(Map<String, dynamic>.from(meal));
  }

  Future<String> sendChatMessage({
    required String message,
    required List<Map<String, String>> history,
    Map<String, dynamic>? mealContext,
  }) async {
    final trimmedMessage = message.trim();
    if (trimmedMessage.isEmpty) {
      throw const MealAnalysisException(code: FailureCode.invalidInput);
    }

    final preferences = await _preferencesPayload();
    final body = <String, dynamic>{
      'message': trimmedMessage,
      'history': history,
      ...?_optionalMealContext(mealContext),
      ...?_optionalPreferences(preferences),
    };

    final response = await _postJson(aiChatWorkflowPath, body);
    final reply = response['reply']?.toString().trim();
    if (reply == null || reply.isEmpty) {
      throw const MealAnalysisException(code: FailureCode.invalidResponse);
    }
    return reply;
  }

  Future<HealthyAlternativesResponse> fetchHealthyAlternatives({
    required String category,
    String query = '',
    int limit = 10,
    CancelToken? cancelToken,
  }) async {
    final preferences = await _preferencesPayload();
    final body = <String, dynamic>{
      'category': category,
      'query': query.trim(),
      'limit': limit,
      ...?_optionalPreferences(preferences),
    };
    final response = await _postJson(
      aiAlternativesWorkflowPath,
      body,
      cancelToken: cancelToken,
    );
    if (response['items'] is! List) {
      throw const MealAnalysisException(code: FailureCode.invalidResponse);
    }
    return HealthyAlternativesResponse.fromJson(response);
  }

  Future<Map<String, dynamic>?> _preferencesPayload() async {
    final store = preferencesStore;
    if (store == null) return null;
    final preferences = await store.load();
    return preferences.toJson();
  }

  Future<Map<String, dynamic>> _imageRequestBody(File image) async {
    late final List<int> bytes;
    try {
      bytes = await image.readAsBytes();
    } on FileSystemException {
      throw const MealAnalysisException(code: FailureCode.invalidInput);
    }

    if (bytes.isEmpty) {
      throw const MealAnalysisException(
        code: FailureCode.invalidInput,
        serverMessage: 'The selected image is empty. Choose another image.',
      );
    }

    final mimeType = _imageMimeType(image.path, bytes);
    if (mimeType == null || !_supportedImageMimes.contains(mimeType)) {
      throw const MealAnalysisException(
        code: FailureCode.invalidInput,
        serverMessage: 'Choose a JPEG, PNG, or WebP image.',
      );
    }

    final base64Length = ((bytes.length + 2) ~/ 3) * 4;
    if (base64Length > _maxImageBase64Chars) {
      throw const MealAnalysisException(
        code: FailureCode.payloadTooLarge,
        statusCode: 413,
        serverMessage: 'The image is too large. Choose a smaller photo.',
      );
    }

    return {'image_base64': base64Encode(bytes), 'image_mime': mimeType};
  }

  String? _imageMimeType(String path, List<int> bytes) {
    final mimeType = lookupMimeType(
      path,
      headerBytes: bytes.take(12).toList(growable: false),
    );
    if (mimeType == 'image/jpg') return 'image/jpeg';
    return mimeType;
  }

  Map<String, dynamic>? _optionalMealContext(
    Map<String, dynamic>? mealContext,
  ) => mealContext == null ? null : {'meal_context': mealContext};

  Map<String, dynamic>? _optionalPreferences(
    Map<String, dynamic>? preferences,
  ) => preferences == null ? null : {'preferences': preferences};

  Future<Map<String, dynamic>> _postJson(
    String path,
    Map<String, dynamic> body, {
    CancelToken? cancelToken,
  }) async {
    try {
      final response = await _dio.post<dynamic>(
        _endpoint(path),
        data: body,
        cancelToken: cancelToken,
        options: Options(validateStatus: (_) => true),
      );

      final statusCode = response.statusCode;
      Map<String, dynamic>? responseMap;
      try {
        responseMap = _decodeResponseMap(response.data);
      } on FormatException {
        if (statusCode == null || statusCode < 200 || statusCode >= 300) {
          throw _responseFailure(statusCode, null);
        }
        rethrow;
      }

      if (statusCode == null || statusCode < 200 || statusCode >= 300) {
        throw _responseFailure(statusCode, responseMap);
      }

      if (responseMap['success'] != true) {
        throw _responseFailure(statusCode, responseMap);
      }
      return responseMap;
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

  String _endpoint(String path) {
    final configuredBaseUrl = _dio.options.baseUrl.trim();
    final baseUrl = configuredBaseUrl.isEmpty
        ? aiWorkflowBaseUrl
        : configuredBaseUrl;
    final normalizedBase = baseUrl.replaceFirst(RegExp(r'/+$'), '');
    final normalizedPath = path.replaceFirst(RegExp(r'^/+'), '');
    return '$normalizedBase/$normalizedPath';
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

  MealAnalysisException _responseFailure(
    int? statusCode,
    Map<String, dynamic>? response,
  ) {
    final responseCode = _extractErrorCode(response);
    final code =
        _mapResponseCode(responseCode) ??
        (statusCode == null || (statusCode >= 200 && statusCode < 300)
            ? FailureCode.invalidResponse
            : _mapStatusCode(statusCode));
    return MealAnalysisException(
      code: code,
      serverMessage: _extractErrorMessage(response),
      statusCode: statusCode,
    );
  }

  String? _extractErrorCode(dynamic rawData) {
    try {
      final map = rawData is Map
          ? Map<String, dynamic>.from(rawData)
          : (rawData is String && rawData.trim().isNotEmpty
                ? Map<String, dynamic>.from(jsonDecode(rawData) as Map)
                : null);
      final error = map?['error'];
      final value = error is Map ? error['code'] : map?['code'];
      final code = value?.toString().trim();
      return code == null || code.isEmpty ? null : code.toUpperCase();
    } catch (_) {
      return null;
    }
  }

  String? _extractErrorMessage(dynamic rawData) {
    try {
      final map = rawData is Map
          ? Map<String, dynamic>.from(rawData)
          : (rawData is String && rawData.trim().isNotEmpty
                ? Map<String, dynamic>.from(jsonDecode(rawData) as Map)
                : null);
      final error = map?['error'];
      final msg = error is Map
          ? error['message']?.toString().trim()
          : map?['message']?.toString().trim();
      if (msg != null && msg.isNotEmpty) return msg;
    } catch (_) {
      // Ignore malformed error bodies and use the mapped failure message.
    }
    return null;
  }

  FailureCode? _mapResponseCode(String? responseCode) => switch (responseCode) {
    'IMAGE_TOO_LARGE' => FailureCode.payloadTooLarge,
    'RATE_LIMITED' => FailureCode.rateLimited,
    'AI_TIMEOUT' => FailureCode.timeout,
    'AI_UNAVAILABLE' ||
    'AI_PROVIDER_ERROR' ||
    'AI_EMPTY_RESPONSE' => FailureCode.aiServiceUnavailable,
    'MALFORMED_JSON' ||
    'MULTIPLE_INPUTS' ||
    'MISSING_INPUT' ||
    'INVALID_DESCRIPTION' ||
    'DESCRIPTION_TOO_LONG' ||
    'INVALID_IMAGE' ||
    'UNSUPPORTED_IMAGE' ||
    'NOT_FOOD' ||
    'MISSING_MESSAGE' ||
    'INVALID_MESSAGE' ||
    'MESSAGE_TOO_LONG' ||
    'INVALID_HISTORY' ||
    'INVALID_MEAL_CONTEXT' => FailureCode.validation,
    _ => null,
  };

  MealAnalysisException _mapDioException(DioException e) {
    final failure = DioFailureMapper.map(e);
    return MealAnalysisException(
      code: failure.code,
      statusCode: failure.statusCode,
    );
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
