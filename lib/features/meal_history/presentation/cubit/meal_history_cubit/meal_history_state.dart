
import 'package:equatable/equatable.dart';
import 'package:nutrivision/core/error/app_failure.dart';
import 'package:nutrivision/features/add_meal/data/models/saved_meal.dart';

sealed class MealHistoryState extends Equatable {
  const MealHistoryState();

  @override
  List<Object?> get props => [];
}

class MealHistoryInitial extends MealHistoryState {
  const MealHistoryInitial();
}

class MealHistoryLoading extends MealHistoryState {
  const MealHistoryLoading();
}

class MealHistoryLoaded extends MealHistoryState {
  const MealHistoryLoaded({
    required this.meals,
    required this.selectedDate,
  });

  final List<SavedMeal> meals;
  final DateTime selectedDate;

  @override
  List<Object?> get props => [meals, selectedDate];
}

class MealHistoryError extends MealHistoryState {
  const MealHistoryError(this.failure);

  final AppFailure failure;

  @override
  List<Object?> get props => [failure];
}
