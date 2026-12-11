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
// The API key comes from app_config (imagebbApiKey, read from the
// IMAGEBB_API_KEY dart-define). It is never hardcoded here.
// WARNING: a key embedded in the client can be extracted from the app
// binary. That is acceptable for this graduation project, but for
// production route uploads through a backend proxy instead.
//
// Dio: there is NO shared Dio singleton in this project — every service
// creates its own Dio (see MealAnalysisService and PexelsImageService).
// This service follows the same pattern, with the same 60-second
// timeouts as MealAnalysisService. It does NOT swallow errors like
// PexelsImageService does: every failure throws a typed
// ImageBBException carrying a FailureCode (same pattern as
// MealAnalysisException). DioException is converted with the existing
// DioFailureMapper, exactly like the repositories do.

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
      : _apiKey = apiKey ?? imagebbApiKey,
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
  final String _apiKey;

  /// Uploads the image at [imagePath] to ImageBB and returns the direct
  /// image URL (e.g. https://i.ibb.co/.../photo.jpg).
  ///
  /// Throws [ImageBBException]:
  ///   * [FailureCode.invalidInput] — empty path, or the file does not exist.
  ///   * [FailureCode.notConfigured] — IMAGEBB_API_KEY was not provided.
  ///   * [FailureCode.invalidResponse] — HTTP error status or a response
  ///     without a usable `data.url`.
  ///   * [FailureCode.network] / [FailureCode.timeout] / others — mapped
  ///     from DioException via DioFailureMapper.
  Future<String> uploadImage(String imagePath) async {
    final trimmedPath = imagePath.trim();
    if (trimmedPath.isEmpty) {
      throw const ImageBBException(
        code: FailureCode.invalidInput,
        serverMessage: 'Image path must not be empty.',
      );
    }
    if (_apiKey.trim().isEmpty) {
      throw const ImageBBException(
        code: FailureCode.notConfigured,
        serverMessage:
            'IMAGEBB_API_KEY is not configured. Run the app with '
            '--dart-define=IMAGEBB_API_KEY=YOUR_KEY.',
      );
    }
    final file = File(trimmedPath);
    if (!await file.exists()) {
      throw ImageBBException(
        code: FailureCode.invalidInput,
        serverMessage: 'Image file does not exist: $trimmedPath',
      );
    }

    try {
      final formData = FormData.fromMap({
        'key': _apiKey.trim(),
        'image': await MultipartFile.fromFile(trimmedPath),
      });

      final response = await _dio.post<Map<String, dynamic>>(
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

      final url = _extractImageUrl(response.data);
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
      // Reuse the existing mapper — same as the repositories do.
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

  /// ImageBB returns `{ "success": true, "data": { "url": "...", ... } }`.
  /// Returns null when the shape is wrong or the URL is empty.
  String? _extractImageUrl(Map<String, dynamic>? data) {
    if (data == null) return null;
    if (data['success'] != true) return null;
    final inner = data['data'];
    if (inner is! Map) return null;
    final url = inner['url']?.toString().trim();
    if (url == null || url.isEmpty) return null;
    return url;
  }
}
