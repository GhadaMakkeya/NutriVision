// Intended path: lib/core/services/imagebb/imagebb_service.dart
//
// ImageBBService — uploads an image file to ImageBB and returns the
// direct image URL. Firestore stores only that URL, never image bytes.
// Firebase Storage is NOT used.
//
// Endpoint: POST https://api.imgbb.com/1/upload
//   multipart/form-data fields: key = API key, image = image file.
//   Method: Future<String> uploadImage(String imagePath)
//
// The API key comes from app_config (imagebbApiKey, read from .env).
// It is never hardcoded or exposed in logs or error messages.

import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:nutrivision/core/config/app_config.dart';
import 'package:nutrivision/core/error/failure_code.dart';
import 'package:nutrivision/core/error/mappers/dio_failure_mapper.dart';

/// Typed error thrown by [ImageBBService].
/// Mirrors [MealAnalysisException] in MealAnalysisService.
class ImageBBException implements Exception {
  const ImageBBException({
    required this.code,
    this.statusCode,
    this.serverMessage,
  });

  final FailureCode code;
  final int? statusCode;

  /// Server / diagnostic message for logs only. Never shown raw to users.
  final String? serverMessage;

  @override
  String toString() =>
      'ImageBBException($code, statusCode: $statusCode, '
      'serverMessage: $serverMessage)';
}

class ImageBBService {
  ImageBBService({Dio? dio, String? apiKey})
      : _apiKeyOverride = apiKey,
        _dio = dio ??
            Dio(
              BaseOptions(
                connectTimeout: const Duration(seconds: 60),
                sendTimeout: const Duration(seconds: 60),
                receiveTimeout: const Duration(seconds: 60),
              ),
            );

  static const String _uploadUrl = 'https://api.imgbb.com/1/upload';

  final Dio _dio;
  final String? _apiKeyOverride;

  String get _resolvedApiKey => (_apiKeyOverride ?? imagebbApiKey).trim();

  /// Uploads the local image at [imagePath] to ImageBB and returns the direct
  /// image URL (e.g. https://i.ibb.co/.../photo.jpg).
  ///
  /// Throws [ImageBBException]:
  ///   * [FailureCode.invalidInput] — empty path, remote URL, or missing file.
  ///   * [FailureCode.notConfigured] — IMAGEBB_API_KEY was not provided.
  ///   * [FailureCode.invalidResponse] — HTTP error status or a response
  ///     without a usable `data.url`.
  ///   * [FailureCode.network] / [FailureCode.timeout] / others — mapped
  ///     from DioException via DioFailureMapper.
  Future<String> uploadImage(String imagePath) async {
    final normalizedPath = _normalizeLocalPath(imagePath);
    if (normalizedPath == null) {
      throw const ImageBBException(
        code: FailureCode.invalidInput,
        serverMessage: 'A valid local image file path is required.',
      );
    }

    final apiKey = _resolvedApiKey;
    if (apiKey.isEmpty) {
      throw const ImageBBException(
        code: FailureCode.notConfigured,
        serverMessage: 'IMAGEBB_API_KEY is not configured in .env.',
      );
    }

    final file = File(normalizedPath);
    if (!await file.exists()) {
      throw const ImageBBException(
        code: FailureCode.invalidInput,
        serverMessage: 'Selected local image file does not exist.',
      );
    }

    try {
      final formData = FormData.fromMap({
        'key': apiKey,
        'image': await MultipartFile.fromFile(normalizedPath),
      });

      final response = await _dio.post<dynamic>(
        _uploadUrl,
        data: formData,
      );

      final statusCode = response.statusCode;
      if (statusCode != null && (statusCode < 200 || statusCode >= 300)) {
        throw ImageBBException(
          code: FailureCode.invalidResponse,
          statusCode: statusCode,
        );
      }

      final responseMap = _decodeResponseMap(response.data);
      final url = _extractImageUrl(responseMap);
      if (url == null) {
        throw ImageBBException(
          code: FailureCode.invalidResponse,
          statusCode: statusCode,
        );
      }
      return url;
    } on ImageBBException {
      rethrow;
    } on DioException catch (e) {
      final failure = DioFailureMapper.map(e);
      throw ImageBBException(
        code: failure.code,
        statusCode: failure.statusCode,
        serverMessage: failure.debugDetails,
      );
    } on FormatException {
      throw const ImageBBException(code: FailureCode.invalidResponse);
    } catch (_) {
      throw const ImageBBException(code: FailureCode.unknown);
    }
  }

  String? _normalizeLocalPath(String rawPath) {
    final trimmed = rawPath.trim();
    if (trimmed.isEmpty) return null;

    final uri = Uri.tryParse(trimmed);
    if (uri != null) {
      final scheme = uri.scheme.toLowerCase();
      if (scheme == 'http' || scheme == 'https') {
        return null;
      }
      if (scheme == 'file') {
        final filePath = uri.toFilePath().trim();
        return filePath.isEmpty ? null : filePath;
      }
    }
    return trimmed;
  }

  Map<String, dynamic>? _decodeResponseMap(dynamic rawData) {
    if (rawData == null) return null;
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

  /// ImageBB returns `{ "success": true, "data": { "url": "...", ... } }`.
  /// Returns null when the shape is wrong or the URL is not a valid HTTP(S) URL.
  String? _extractImageUrl(Map<String, dynamic>? data) {
    if (data == null) return null;
    if (data['success'] != true) return null;
    final inner = data['data'];
    if (inner is! Map) return null;
    final rawUrl =
        (inner['url'] ?? inner['display_url'])?.toString().trim();
    if (rawUrl == null || rawUrl.isEmpty) return null;
    final uri = Uri.tryParse(rawUrl);
    if (uri == null) return null;
    final scheme = uri.scheme.toLowerCase();
    if ((scheme != 'http' && scheme != 'https') || uri.host.isEmpty) {
      return null;
    }
    return rawUrl;
  }
}
