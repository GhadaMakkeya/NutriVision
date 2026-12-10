
import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nutrivision/core/error/app_failure.dart';
import 'package:nutrivision/core/error/failure_code.dart';
import 'package:nutrivision/core/services/firebase/firestore_service.dart';
import 'package:nutrivision/core/services/firebase/firebase_auth_service.dart';
import 'package:nutrivision/features/add_meal/data/models/saved_meal.dart';
import 'package:nutrivision/features/meal_history/domain/repositories/meal_history_repository.dart';
import 'meal_history_state.dart';

class MealHistoryCubit extends Cubit<MealHistoryState> {
  MealHistoryCubit({
    required MealHistoryRepository repository,
    required FirebaseAuthService authService,
  })  : _repository = repository,
        _authService = authService,
        super(const MealHistoryInitial());

  final MealHistoryRepository _repository;
  final FirebaseAuthService _authService;

  StreamSubscription<List<SavedMeal>>? _subscription;

  List<SavedMeal> _allMeals = [];

  DateTime _selectedDate = DateTime.now();

  DateTime get selectedDate => _selectedDate;

  Future<void> loadMeals() async {
    final userId = _authService.currentUser?.uid;

    if (userId == null) {
      emit(
        MealHistoryError(
          AppFailure(
            code: FailureCode.unauthorized,
            customMessage: 'Please log in to view your meal history.',
          ),
        ),
      );
      return;
    }

    emit(const MealHistoryLoading());

    await _subscription?.cancel();

    _subscription = _repository.watchMeals(userId).listen(
      (meals) {
        _allMeals = List<SavedMeal>.from(meals)
          ..sort((a, b) {
            final dateA = a.createdAt ?? DateTime.fromMillisecondsSinceEpoch(0);
            final dateB = b.createdAt ?? DateTime.fromMillisecondsSinceEpoch(0);
            return dateB.compareTo(dateA);
          });

        _emitFilteredMeals();
      },
      onError: (Object error) {
        if (error is FirestoreServiceException) {
          emit(
            MealHistoryError(
              AppFailure(
                code: error.code,
                statusCode: error.statusCode,
                debugDetails: error.debugDetails,
              ),
            ),
          );
        } else {
          emit(
            MealHistoryError(
              const AppFailure(code: FailureCode.unknown),
            ),
          );
        }
      },
    );
  }

  void selectDate(DateTime date) {
    _selectedDate = DateTime(date.year, date.month, date.day);
    _emitFilteredMeals();
  }

  void changeMonth(int offset) {
    final newDate = DateTime(
      _selectedDate.year,
      _selectedDate.month + offset,
      1,
    );

    final lastDay = DateTime(newDate.year, newDate.month + 1, 0).day;
    final day = _selectedDate.day > lastDay
        ? lastDay
        : _selectedDate.day;

    _selectedDate = DateTime(newDate.year, newDate.month, day);
    _emitFilteredMeals();
  }

  void _emitFilteredMeals() {
    if (isClosed) return;

    final filteredMeals = _allMeals.where((meal) {
      final createdAt = meal.createdAt;
      if (createdAt == null) return false;

      return createdAt.year == _selectedDate.year &&
          createdAt.month == _selectedDate.month &&
          createdAt.day == _selectedDate.day;
    }).toList();

    emit(
      MealHistoryLoaded(
        meals: filteredMeals,
        selectedDate: _selectedDate,
      ),
    );
  }

  Future<void> deleteMeal(String mealId) async {
    final userId = _authService.currentUser?.uid;
    if (userId == null) return;

    try {
      await _repository.deleteMeal(
        userId: userId,
        mealId: mealId,
      );
      // The Firestore stream updates the displayed list automatically.
    } on FirestoreServiceException catch (e) {
      emit(
        MealHistoryError(
          AppFailure(
            code: e.code,
            statusCode: e.statusCode,
            debugDetails: e.debugDetails,
          ),
        ),
      );
    } catch (e) {
      emit(
        const MealHistoryError(
          AppFailure(code: FailureCode.unknown),
        ),
      );
    }
  }

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return super.close();
  }
}
