import 'package:equatable/equatable.dart';
import 'package:nutrivision/core/error/app_failure.dart';
import '../../data/models/meal_analysis.dart';

enum MealInputMethod { text, image }

sealed class AddMealState extends Equatable {
  const AddMealState({
    required this.inputMethod,
    this.imagePath,
  });

  final MealInputMethod inputMethod;
  final String? imagePath;

  @override
  List<Object?> get props => [inputMethod, imagePath];
}

final class AddMealInitial extends AddMealState {
  const AddMealInitial({
    super.inputMethod = MealInputMethod.text,
    super.imagePath,
  });
}

final class AddMealLoading extends AddMealState {
  const AddMealLoading({
    required super.inputMethod,
    super.imagePath,
  });
}

final class AddMealSuccess extends AddMealState {
  const AddMealSuccess({
    required super.inputMethod,
    required this.analysis,
    super.imagePath,
  });

  final MealAnalysis analysis;

  @override
  List<Object?> get props => [inputMethod, imagePath, analysis];
}

final class AddMealFailure extends AddMealState {
  const AddMealFailure({
    required super.inputMethod,
    required this.failure,
    super.imagePath,
  });

  final AppFailure failure;

  @override
  List<Object?> get props => [inputMethod, imagePath, failure];
}
