import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nutrivision/core/utils/app_logger.dart';
import 'package:nutrivision/features/dietary_preferences/data/models/dietary_preferences.dart';
import 'package:nutrivision/features/dietary_preferences/data/repos/dietary_preferences_store.dart';

import 'dietary_preferences_state.dart';

class DietaryPreferencesCubit extends Cubit<DietaryPreferencesState> {
  DietaryPreferencesCubit(this._store) : super(const DietaryPreferencesState());

  final DietaryPreferencesStore _store;

  Future<void> loadPreferences() async {
    if (isClosed) return;
    emit(state.copyWith(isLoading: true, hasLoadError: false));
    try {
      final preferences = await _store.load();
      if (isClosed) return;
      emit(
        state.copyWith(
          dietary: Set.unmodifiable(preferences.dietary),
          allergies: Set.unmodifiable(preferences.allergies),
          otherAllergy: preferences.otherAllergy,
          isLoading: false,
          hasLoadError: false,
        ),
      );
    } catch (error, stackTrace) {
      AppLogger.log(
        'Failed to load dietary preferences: $error\n$stackTrace',
        name: 'DietaryPreferencesCubit',
      );
      if (isClosed) return;
      emit(state.copyWith(isLoading: false, hasLoadError: true));
    }
  }

  void toggleDiet(String value) {
    if (isClosed || state.isSaving) return;
    final dietary = Set<String>.of(state.dietary);
    if (!dietary.add(value)) {
      dietary.remove(value);
    } else if (value == 'vegetarian') {
      dietary.remove('vegan');
    } else if (value == 'vegan') {
      dietary.remove('vegetarian');
    }
    emit(
      state.copyWith(
        dietary: Set.unmodifiable(dietary),
        saveStatus: DietaryPreferencesSaveStatus.idle,
      ),
    );
  }

  void toggleAllergy(String value) {
    if (isClosed || state.isSaving) return;
    final allergies = Set<String>.of(state.allergies);
    if (!allergies.add(value)) allergies.remove(value);
    emit(
      state.copyWith(
        allergies: Set.unmodifiable(allergies),
        saveStatus: DietaryPreferencesSaveStatus.idle,
      ),
    );
  }

  void updateOtherAllergy(String value) {
    if (isClosed || state.isSaving) return;
    emit(
      state.copyWith(
        otherAllergy: value,
        saveStatus: DietaryPreferencesSaveStatus.idle,
      ),
    );
  }

  Future<void> save() async {
    if (isClosed || state.isSaving) return;

    final otherAllergy = state.otherAllergy.trim();
    if (state.allergies.contains('other') && otherAllergy.isEmpty) {
      emit(
        state.copyWith(
          saveStatus: DietaryPreferencesSaveStatus.otherAllergyRequired,
        ),
      );
      return;
    }

    emit(
      state.copyWith(
        isSaving: true,
        saveStatus: DietaryPreferencesSaveStatus.idle,
      ),
    );

    try {
      await _store.save(
        DietaryPreferences(
          dietary: state.dietary.toList(growable: false),
          allergies: state.allergies.toList(growable: false),
          otherAllergy: otherAllergy,
        ),
      );
      if (isClosed) return;
      emit(
        state.copyWith(
          isSaving: false,
          saveStatus: DietaryPreferencesSaveStatus.saved,
        ),
      );
    } catch (error, stackTrace) {
      AppLogger.log(
        'Failed to save dietary preferences: $error\n$stackTrace',
        name: 'DietaryPreferencesCubit',
      );
      if (isClosed) return;
      emit(
        state.copyWith(
          isSaving: false,
          saveStatus: DietaryPreferencesSaveStatus.failed,
        ),
      );
    }
  }
}
