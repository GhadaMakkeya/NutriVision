import 'package:dio/dio.dart';
import 'package:nutrivision/core/config/meal_api_config.dart';
import 'package:nutrivision/core/error/app_failure.dart';
import 'package:nutrivision/core/error/app_result.dart';
import 'package:nutrivision/core/error/failure_code.dart';
import 'package:nutrivision/core/error/mappers/dio_failure_mapper.dart';
import '../../domain/entities/nutrition_analysis.dart';
import '../../domain/repos/add_meal_repository.dart';
import '../data_sources/meal_analysis_remote_data_source.dart';

class AddMealRepositoryImpl implements AddMealRepository {
  const AddMealRepositoryImpl(this._remoteDataSource);

  final MealAnalysisRemoteDataSource _remoteDataSource;

  @override
  Future<AppResult<NutritionAnalysis>> analyzeMeal({
    String? imagePath,
    String? description,
  }) async {
    // If baseUrl is empty, return notConfigured without sending any request.
    if (MealApiConfig.baseUrl.trim().isEmpty) {
      return const Err(AppFailure(code: FailureCode.notConfigured));
    }

    final hasImage = imagePath != null && imagePath.trim().isNotEmpty;
    final hasDescription =
        description != null && description.trim().isNotEmpty;

    if (!hasImage && !hasDescription) {
      return const Err(AppFailure(code: FailureCode.invalidInput));
    }

    try {
      final result = await _remoteDataSource.analyzeMeal(
        imagePath: imagePath,
        description: description,
      );
      return Success(result);
    } on DioException catch (e) {
      return Err(DioFailureMapper.map(e));
    } on FormatException catch (e) {
      return Err(
        AppFailure(
          code: FailureCode.invalidResponse,
          debugDetails: e.message,
        ),
      );
    } catch (e) {
      return Err(
        AppFailure(
          code: FailureCode.unknown,
          debugDetails: e.toString(),
        ),
      );
    }
  }
}
