import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nutrivision/features/add_meal/data/services/meal_analysis_service.dart';
import 'package:nutrivision/features/healthy_alternatives/data/models/alternative_suggestion.dart';

import 'healthy_alternatives_state.dart';

class HealthyAlternativesCubit extends Cubit<HealthyAlternativesState> {
  HealthyAlternativesCubit(this._service)
    : super(const HealthyAlternativesState());

  final MealAnalysisService _service;
  Timer? _searchDebounce;
  CancelToken? _activeRequest;
  final Map<({String category, String query}), HealthyAlternativesResponse>
  _responseCache = {};
  int _requestId = 0;
  static const _filterDebounceDuration = Duration(milliseconds: 350);
  static const _maxCachedResponses = 12;

  void onSearchChanged(String query) {
    if (isClosed) return;
    final previousQuery = state.query.trim();
    final nextQuery = query.trim();
    if (state.query == query) return;

    emit(state.copyWith(query: query));
    if (previousQuery == nextQuery) return;
    _scheduleAlternativesFetch();
  }

  void selectCategory(String category) {
    if (isClosed || state.category == category) return;
    emit(state.copyWith(category: category));
    _scheduleAlternativesFetch();
  }

  void _scheduleAlternativesFetch() {
    _searchDebounce?.cancel();
    _invalidateActiveRequest();
    if (_restoreCachedResponse()) return;

    _searchDebounce = Timer(
      _filterDebounceDuration,
      () => unawaited(loadAlternatives()),
    );
  }

  bool _restoreCachedResponse() {
    final response = _responseCache[_currentCacheKey];
    if (response == null) return false;

    emit(
      state.copyWith(
        response: response,
        isLoading: false,
        clearErrorMessage: true,
      ),
    );
    return true;
  }

  ({String category, String query}) get _currentCacheKey =>
      (category: state.category, query: state.query.trim());

  void _cacheResponse(
    ({String category, String query}) key,
    HealthyAlternativesResponse response,
  ) {
    _responseCache.remove(key);
    _responseCache[key] = response;
    if (_responseCache.length > _maxCachedResponses) {
      _responseCache.remove(_responseCache.keys.first);
    }
  }

  void _invalidateActiveRequest() {
    _requestId++;
    _activeRequest?.cancel('Healthy alternatives filters changed');
    _activeRequest = null;
  }

  Future<void> loadAlternatives({bool forceRefresh = false}) async {
    if (isClosed) return;

    _searchDebounce?.cancel();
    _searchDebounce = null;
    if (!forceRefresh && _restoreCachedResponse()) {
      _invalidateActiveRequest();
      return;
    }

    _activeRequest?.cancel('A newer healthy alternatives request started');
    final requestId = ++_requestId;
    final cancelToken = CancelToken();
    _activeRequest = cancelToken;
    final category = state.category;
    final query = state.query.trim();
    final cacheKey = (category: category, query: query);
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
        cancelToken: cancelToken,
      );
      if (isClosed || requestId != _requestId) return;
      _cacheResponse(cacheKey, response);
      emit(state.copyWith(response: response, isLoading: false));
    } on MealAnalysisException catch (error) {
      if (isClosed || requestId != _requestId) return;
      emit(state.copyWith(errorMessage: error.serverMessage, isLoading: false));
    } catch (_) {
      if (isClosed || requestId != _requestId) return;
      emit(state.copyWith(isLoading: false));
    } finally {
      if (identical(_activeRequest, cancelToken)) {
        _activeRequest = null;
      }
    }
  }

  Future<void> reloadAfterPreferencesChanged() {
    _responseCache.clear();
    return loadAlternatives(forceRefresh: true);
  }

  @override
  Future<void> close() {
    _searchDebounce?.cancel();
    _invalidateActiveRequest();
    return super.close();
  }
}
