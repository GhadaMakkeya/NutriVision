import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nutrivision/core/error/app_failure.dart';
import 'package:nutrivision/core/error/failure_code.dart';
import 'package:nutrivision/features/add_meal/data/models/meal_analysis.dart';
import 'package:nutrivision/features/add_meal/domain/repos/add_meal_repository.dart';

import 'meal_result_state.dart';

class MealResultCubit extends Cubit<MealResultState> {
  MealResultCubit(this._repository) : super(const MealResultState());

  final AddMealRepository _repository;
  String? _alternativeName;

  String? resolveImageUrl({
    required String? argumentImageUrl,
    required bool isAlternative,
  }) {
    final argumentUrl = argumentImageUrl?.trim();
    final analysisUrl = state.analysis?.imageUrl.trim();

    if (isAlternative) {
      return argumentUrl?.isNotEmpty == true ? argumentUrl : analysisUrl;
    }
    return analysisUrl?.isNotEmpty == true ? analysisUrl : argumentUrl;
  }

  void initialize({
    required MealAnalysis? analysis,
    required bool isAlternative,
  }) {
    _alternativeName = analysis?.name;
    emit(MealResultState(analysis: analysis));

    if (isAlternative) unawaited(analyzeAlternative());
  }

  Future<void> retryAlternative() => analyzeAlternative();

  Future<void> analyzeAlternative() async {
    if (isClosed || state.isAnalyzingAlternative) return;

    final name = _alternativeName?.trim() ?? '';
    if (name.isEmpty) {
      emit(
        state.copyWith(
          isAnalyzingAlternative: false,
          alternativeFailure: const AppFailure(code: FailureCode.invalidInput),
        ),
      );
      return;
    }

    emit(
      state.copyWith(
        isAnalyzingAlternative: true,
        clearAlternativeFailure: true,
      ),
    );

    try {
      final result = await _repository.analyzeMeal(description: name);
      if (isClosed) return;

      result.when(
        onSuccess: (analysis) => emit(
          state.copyWith(
            analysis: analysis,
            isAnalyzingAlternative: false,
            clearAlternativeFailure: true,
          ),
        ),
        onError: (failure) => emit(
          state.copyWith(
            isAnalyzingAlternative: false,
            alternativeFailure: failure,
          ),
        ),
      );
    } catch (_) {
      if (isClosed) return;
      emit(
        state.copyWith(
          isAnalyzingAlternative: false,
          alternativeFailure: const AppFailure(code: FailureCode.unknown),
        ),
      );
    }
  }

  Future<void> saveMeal({
    String? imagePath,
    String? imageUrl,
  }) async {
    if (isClosed || state.isSaving || state.isSaved) return;

    final analysis = state.analysis;
    if (analysis == null) {
      emit(
        state.copyWith(
          isSaving: false,
          saveFailure: const AppFailure(code: FailureCode.invalidInput),
        ),
      );
      return;
    }

    emit(
      state.copyWith(
        isSaving: true,
        clearSaveFailure: true,
      ),
    );

    try {
      final result = await _repository.saveMeal(
        analysis: analysis,
        imagePath: imagePath,
        imageUrl: imageUrl,
      );
      if (isClosed) return;

      result.when(
        onSuccess: (mealId) => emit(
          state.copyWith(
            isSaving: false,
            isSaved: true,
            savedMealId: mealId,
            clearSaveFailure: true,
          ),
        ),
        onError: (failure) => emit(
          state.copyWith(
            isSaving: false,
            saveFailure: failure,
          ),
        ),
      );
    } catch (_) {
      if (isClosed) return;
      emit(
        state.copyWith(
          isSaving: false,
          saveFailure: const AppFailure(code: FailureCode.unknown),
        ),
      );
    }
  }
}
