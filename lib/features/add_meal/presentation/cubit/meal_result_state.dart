import 'package:equatable/equatable.dart';
import 'package:nutrivision/core/error/app_failure.dart';
import 'package:nutrivision/features/add_meal/data/models/meal_analysis.dart';

class MealResultState extends Equatable {
  const MealResultState({
    this.analysis,
    this.isAnalyzingAlternative = false,
    this.alternativeFailure,
    this.isSaving = false,
    this.isSaved = false,
    this.savedMealId,
    this.saveFailure,
  });

  final MealAnalysis? analysis;
  final bool isAnalyzingAlternative;
  final AppFailure? alternativeFailure;
  final bool isSaving;
  final bool isSaved;
  final String? savedMealId;
  final AppFailure? saveFailure;

  MealResultState copyWith({
    MealAnalysis? analysis,
    bool? isAnalyzingAlternative,
    AppFailure? alternativeFailure,
    bool clearAlternativeFailure = false,
    bool? isSaving,
    bool? isSaved,
    String? savedMealId,
    AppFailure? saveFailure,
    bool clearSaveFailure = false,
  }) {
    return MealResultState(
      analysis: analysis ?? this.analysis,
      isAnalyzingAlternative:
          isAnalyzingAlternative ?? this.isAnalyzingAlternative,
      alternativeFailure: clearAlternativeFailure
          ? null
          : alternativeFailure ?? this.alternativeFailure,
      isSaving: isSaving ?? this.isSaving,
      isSaved: isSaved ?? this.isSaved,
      savedMealId: savedMealId ?? this.savedMealId,
      saveFailure:
          clearSaveFailure ? null : saveFailure ?? this.saveFailure,
    );
  }

  @override
  List<Object?> get props => [
    analysis,
    isAnalyzingAlternative,
    alternativeFailure,
    isSaving,
    isSaved,
    savedMealId,
    saveFailure,
  ];
}
