import 'package:equatable/equatable.dart';
import 'package:nutrivision/core/error/app_failure.dart';
import 'package:nutrivision/features/add_meal/data/models/meal_analysis.dart';

class MealResultState extends Equatable {
  const MealResultState({
    this.analysis,
    this.isAnalyzingAlternative = false,
    this.alternativeFailure,
  });

  final MealAnalysis? analysis;
  final bool isAnalyzingAlternative;
  final AppFailure? alternativeFailure;

  MealResultState copyWith({
    MealAnalysis? analysis,
    bool? isAnalyzingAlternative,
    AppFailure? alternativeFailure,
    bool clearAlternativeFailure = false,
  }) {
    return MealResultState(
      analysis: analysis ?? this.analysis,
      isAnalyzingAlternative:
          isAnalyzingAlternative ?? this.isAnalyzingAlternative,
      alternativeFailure: clearAlternativeFailure
          ? null
          : alternativeFailure ?? this.alternativeFailure,
    );
  }

  @override
  List<Object?> get props => [
    analysis,
    isAnalyzingAlternative,
    alternativeFailure,
  ];
}
