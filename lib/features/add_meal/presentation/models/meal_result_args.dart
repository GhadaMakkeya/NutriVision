import '../../data/models/meal_analysis.dart';

class MealResultArgs {
  const MealResultArgs({
    required this.analysis,
    this.imagePath,
    this.imageUrl,
    this.imageAuthor,
    this.imageAuthorUrl,
    this.imageSourceUrl,
    this.isAlternative = false,
  });

  final MealAnalysis analysis;

  /// The user's local photo path. Only present for the original meal.
  final String? imagePath;

  /// Workflow-provided hosted photo URL, primarily used for selected
  /// alternatives while their full nutrition analysis is loading.
  final String? imageUrl;
  final String? imageAuthor;
  final String? imageAuthorUrl;
  final String? imageSourceUrl;

  /// True when this screen is showing an alternative's details.
  /// When true: hides the Healthy Alternatives section and uses
  /// [imageUrl] or [analysis.imageUrl] instead of [imagePath].
  final bool isAlternative;
}
