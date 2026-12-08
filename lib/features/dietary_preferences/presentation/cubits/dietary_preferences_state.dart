import 'package:equatable/equatable.dart';

enum DietaryPreferencesSaveStatus { idle, otherAllergyRequired, saved, failed }

class DietaryPreferencesState extends Equatable {
  const DietaryPreferencesState({
    this.dietary = const {},
    this.allergies = const {},
    this.otherAllergy = '',
    this.isLoading = true,
    this.hasLoadError = false,
    this.isSaving = false,
    this.saveStatus = DietaryPreferencesSaveStatus.idle,
  });

  final Set<String> dietary;
  final Set<String> allergies;
  final String otherAllergy;
  final bool isLoading;
  final bool hasLoadError;
  final bool isSaving;
  final DietaryPreferencesSaveStatus saveStatus;

  DietaryPreferencesState copyWith({
    Set<String>? dietary,
    Set<String>? allergies,
    String? otherAllergy,
    bool? isLoading,
    bool? hasLoadError,
    bool? isSaving,
    DietaryPreferencesSaveStatus? saveStatus,
  }) {
    return DietaryPreferencesState(
      dietary: dietary ?? this.dietary,
      allergies: allergies ?? this.allergies,
      otherAllergy: otherAllergy ?? this.otherAllergy,
      isLoading: isLoading ?? this.isLoading,
      hasLoadError: hasLoadError ?? this.hasLoadError,
      isSaving: isSaving ?? this.isSaving,
      saveStatus: saveStatus ?? this.saveStatus,
    );
  }

  @override
  List<Object?> get props => [
    dietary,
    allergies,
    otherAllergy,
    isLoading,
    hasLoadError,
    isSaving,
    saveStatus,
  ];
}
