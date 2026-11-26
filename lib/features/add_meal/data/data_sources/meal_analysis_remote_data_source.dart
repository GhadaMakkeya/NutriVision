import 'package:dio/dio.dart';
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

  @override
  Future<NutritionAnalysisModel> analyzeMeal({
    String? imagePath,
    String? description,
  }) async {
    final map = <String, dynamic>{};

    if (imagePath != null && imagePath.trim().isNotEmpty) {
      final fileName = imagePath.split(RegExp(r'[\\/]')).last;
      map[MealApiConfig.imageField] = await MultipartFile.fromFile(
        imagePath,
        filename: fileName,
      );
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
}
