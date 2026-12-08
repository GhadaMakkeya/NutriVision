import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nutrivision/core/error/app_result.dart';
import '../../data/models/meal_analysis.dart';
import '../../domain/repos/add_meal_repository.dart';
import 'save_meal_state.dart';

class SaveMealCubit extends Cubit<SaveMealState> {
  SaveMealCubit(this._repository) : super(const SaveMealInitial());

  final AddMealRepository _repository;

  Future<void> saveMeal({
    required MealAnalysis analysis,
    String? imagePath,
  }) async {
    if (isClosed || state is SaveMealLoading || state is SaveMealSuccess) {
      return;
    }

    emit(const SaveMealLoading());

    final result = await _repository.saveMeal(
      analysis: analysis,
      imagePath: imagePath,
    );

    if (isClosed) return;

    switch (result) {
      case Success(:final data):
        emit(SaveMealSuccess(data));
      case Err(:final failure):
        emit(SaveMealFailure(failure));
    }
  }
}
