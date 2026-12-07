import 'dart:io';

import 'package:nutrivision/core/error/app_failure.dart';
import 'package:nutrivision/core/error/app_result.dart';
import 'package:nutrivision/core/error/failure_code.dart';
import '../../domain/repos/add_meal_repository.dart';
import '../models/meal_analysis.dart';
import '../services/meal_analysis_service.dart';

class AddMealRepositoryImpl implements AddMealRepository {
  const AddMealRepositoryImpl(this._service);

  final MealAnalysisService _service;

  @override
  Future<AppResult<MealAnalysis>> analyzeMeal({
    String? imagePath,
    String? description,
  }) async {
    final hasImage = imagePath != null && imagePath.trim().isNotEmpty;
    final hasDescription =
        description != null && description.trim().isNotEmpty;

    if (!hasImage && !hasDescription) {
      return const Err(AppFailure(code: FailureCode.invalidInput));
    }

    // Enforce one input method per request.
    if (hasImage && hasDescription) {
      return const Err(AppFailure(code: FailureCode.invalidInput));
    }

    try {
      final result = await _service.analyze(
        description: hasDescription ? description.trim() : null,
        image: hasImage ? File(imagePath) : null,
      );
      return Success(result);
    } on MealAnalysisException catch (e) {
      return Err(
        AppFailure(
          code: e.code,
          statusCode: e.statusCode,
          customMessage: e.serverMessage,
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
