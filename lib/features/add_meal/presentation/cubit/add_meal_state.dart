import 'package:equatable/equatable.dart';
import 'package:nutrivision/core/error/app_failure.dart';
import '../../domain/entities/nutrition_analysis.dart';

sealed class AddMealState extends Equatable {
  const AddMealState();

  @override
  List<Object?> get props => [];
}

final class AddMealInitial extends AddMealState {
  const AddMealInitial();
}

final class AddMealImageSelected extends AddMealState {
  const AddMealImageSelected(this.imagePath);

  final String imagePath;

  @override
  List<Object?> get props => [imagePath];
}

final class AddMealLoading extends AddMealState {
  const AddMealLoading();
}

final class AddMealSuccess extends AddMealState {
  const AddMealSuccess({
    required this.analysis,
    this.imagePath,
  });

  final NutritionAnalysis analysis;
  final String? imagePath;

  @override
  List<Object?> get props => [analysis, imagePath];
}

final class AddMealNotFood extends AddMealState {
  const AddMealNotFood();
}

final class AddMealFailure extends AddMealState {
  const AddMealFailure(this.failure);

  final AppFailure failure;

  @override
  List<Object?> get props => [failure];
}
