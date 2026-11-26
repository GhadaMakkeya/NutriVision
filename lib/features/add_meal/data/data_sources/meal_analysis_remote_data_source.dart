import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:nutrivision/core/config/meal_api_config.dart';
import '../models/nutrition_analysis_model.dart';

abstract interface class MealAnalysisRemoteDataSource {
  Future<NutritionAnalysisModel> analyzeMeal({
    String? imagePath,
    String? description,
  });
}

class MealAnalysisRemoteDataSourceImpl
    implements MealAnalysisRemoteDataSource {
  const MealAnalysisRemoteDataSourceImpl(this._dio);

  final Dio _dio;

  static const int _maxImageDimension = 1024;
  static const int _jpegQuality = 82;

  @override
  Future<NutritionAnalysisModel> analyzeMeal({
    String? imagePath,
    String? description,
  }) async {
    final map = <String, dynamic>{};

    if (imagePath != null && imagePath.trim().isNotEmpty) {
      map[MealApiConfig.imageField] = await _buildImageMultipartFile(imagePath);
    }

    if (description != null && description.trim().isNotEmpty) {
      map[MealApiConfig.descriptionField] = description.trim();
    }

    final formData = FormData.fromMap(map);

    final response = await _dio.post<dynamic>(
      MealApiConfig.analyzePath,
      data: formData,
    );

    return NutritionAnalysisModel.fromRawData(response.data);
  }

  Future<MultipartFile> _buildImageMultipartFile(String imagePath) async {
    final originalFileName = imagePath.split(RegExp(r'[\\/]')).last;

    try {
      final originalSizeBytes = await File(imagePath).length();
      final compressedBytes = await FlutterImageCompress.compressWithFile(
        imagePath,
        minWidth: _maxImageDimension,
        minHeight: _maxImageDimension,
        quality: _jpegQuality,
        format: CompressFormat.jpeg,
      );

      if (compressedBytes != null && compressedBytes.isNotEmpty) {
        if (kDebugMode) {
          final originalKb = (originalSizeBytes / 1024).toStringAsFixed(1);
          final compressedKb =
              (compressedBytes.length / 1024).toStringAsFixed(1);
          debugPrint(
            '[MealApi] Image compressed: '
            'original=${originalKb}KB -> compressed=${compressedKb}KB',
          );
        }

        return MultipartFile.fromBytes(
          compressedBytes,
          filename: _toJpegFileName(originalFileName),
          contentType: DioMediaType('image', 'jpeg'),
        );
      }

      if (kDebugMode) {
        debugPrint(
          '[MealApi] Image compression returned empty output; '
          'falling back to original file.',
        );
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint(
          '[MealApi] Image compression failed ($e); '
          'falling back to original file.',
        );
      }
    }

    return MultipartFile.fromFile(
      imagePath,
      filename: originalFileName,
    );
  }

  String _toJpegFileName(String fileName) {
    final trimmed = fileName.trim();
    if (trimmed.isEmpty) return 'meal.jpg';

    final dotIndex = trimmed.lastIndexOf('.');
    if (dotIndex <= 0) return '$trimmed.jpg';
    return '${trimmed.substring(0, dotIndex)}.jpg';
  }
}
