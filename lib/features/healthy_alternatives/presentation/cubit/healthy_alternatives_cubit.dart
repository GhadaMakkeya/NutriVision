import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nutrivision/features/add_meal/data/services/meal_analysis_service.dart';

import 'healthy_alternatives_state.dart';

class HealthyAlternativesCubit extends Cubit<HealthyAlternativesState> {
  HealthyAlternativesCubit(this._service)
    : super(const HealthyAlternativesState());

  final MealAnalysisService _service;
  Timer? _searchDebounce;
  int _requestId = 0;

  void onSearchChanged(String query) {
    if (isClosed) return;
    emit(state.copyWith(query: query));
    _searchDebounce?.cancel();
    _searchDebounce = Timer(
      const Duration(milliseconds: 350),
      () => unawaited(loadAlternatives()),
    );
  }

  void selectCategory(String category) {
    if (isClosed || state.category == category) return;
    _searchDebounce?.cancel();
    emit(state.copyWith(category: category));
    unawaited(loadAlternatives());
  }

  Future<void> loadAlternatives() async {
    if (isClosed) return;

    final requestId = ++_requestId;
    final category = state.category;
    final query = state.query.trim();
    emit(
      state.copyWith(
        isLoading: true,
        clearResponse: true,
        clearErrorMessage: true,
      ),
    );

    try {
      final response = await _service.fetchHealthyAlternatives(
        category: category,
        query: query,
        limit: 10,
      );
      if (isClosed || requestId != _requestId) return;
      emit(state.copyWith(response: response, isLoading: false));
    } on MealAnalysisException catch (error) {
      if (isClosed || requestId != _requestId) return;
      emit(state.copyWith(errorMessage: error.serverMessage, isLoading: false));
    } catch (_) {
      if (isClosed || requestId != _requestId) return;
      emit(state.copyWith(isLoading: false));
    }
  }

  @override
  Future<void> close() {
    _searchDebounce?.cancel();
    _requestId++;
    return super.close();
  }
}
