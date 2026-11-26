import 'package:nutrivision/core/error/app_result.dart';
import '../../data/models/meal_analysis.dart';

abstract interface class AddMealRepository {
  Future<AppResult<MealAnalysis>> analyzeMeal({
    String? imagePath,
    String? description,
  });
}
