import '../../data/models/meal_analysis.dart';

class MealResultArgs {
  const MealResultArgs({
    required this.analysis,
    this.imagePath,
    this.isAlternative = false,
  });

  final MealAnalysis analysis;

  /// The user's local photo path. Only present for the original meal.
  final String? imagePath;

  /// True when this screen is showing an alternative's details.
  /// When true: hides the Healthy Alternatives section and uses
  /// [analysis.imageQuery] via Pexels instead of [imagePath].
  final bool isAlternative;
}
