import '../../domain/entities/nutrition_analysis.dart';

class MealResultArgs {
  const MealResultArgs({
    required this.analysis,
    this.imagePath,
  });

  final NutritionAnalysis analysis;
  final String? imagePath;
}
