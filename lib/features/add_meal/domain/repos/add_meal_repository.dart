import 'package:nutrivision/core/error/app_result.dart';
import '../entities/nutrition_analysis.dart';

abstract interface class AddMealRepository {
  Future<AppResult<NutritionAnalysis>> analyzeMeal({
    String? imagePath,
    String? description,
  });
}
