import 'package:equatable/equatable.dart';
import 'package:nutrivision/core/error/app_failure.dart';

sealed class SaveMealState extends Equatable {
  const SaveMealState();

  @override
  List<Object?> get props => [];
}

final class SaveMealInitial extends SaveMealState {
  const SaveMealInitial();
}

final class SaveMealLoading extends SaveMealState {
  const SaveMealLoading();
}

final class SaveMealSuccess extends SaveMealState {
  const SaveMealSuccess(this.mealId);

  final String mealId;

  @override
  List<Object?> get props => [mealId];
}

final class SaveMealFailure extends SaveMealState {
  const SaveMealFailure(this.failure);

  final AppFailure failure;

  @override
  List<Object?> get props => [failure];
}
