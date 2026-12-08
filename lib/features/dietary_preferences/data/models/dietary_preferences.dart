class DietaryPreferences {
  const DietaryPreferences({
    this.dietary = const [],
    this.allergies = const [],
    this.otherAllergy = '',
  });

  final List<String> dietary;
  final List<String> allergies;
  final String otherAllergy;

  Map<String, dynamic> toJson() => {
    'dietary': dietary,
    'allergies': allergies,
    'other_allergy': otherAllergy.trim(),
  };

  /// Firestore representation. Keep this separate from [toJson], which is
  /// also used by the meal-analysis API and uses its existing snake_case key.
  Map<String, dynamic> toFirestoreMap() => {
    'dietary': dietary,
    'allergies': allergies,
    'otherAllergy': otherAllergy.trim(),
  };

  factory DietaryPreferences.fromJson(Map<String, dynamic> json) {
    return _fromMap(
      json,
      otherAllergyKeys: const ['other_allergy', 'otherAllergy'],
    );
  }

  factory DietaryPreferences.fromFirestoreMap(Map<String, dynamic> json) {
    return _fromMap(
      json,
      otherAllergyKeys: const ['otherAllergy', 'other_allergy'],
    );
  }

  static DietaryPreferences _fromMap(
    Map<String, dynamic> json, {
    required List<String> otherAllergyKeys,
  }) {
    List<String> values(String key) => json[key] is List
        ? (json[key] as List)
              .whereType<String>()
              .map((value) => value.trim())
              .where((value) => value.isNotEmpty)
              .toSet()
              .toList(growable: false)
        : const [];

    return DietaryPreferences(
      dietary: values('dietary'),
      allergies: values('allergies'),
      otherAllergy: _firstString(json, otherAllergyKeys),
    );
  }
}

String _firstString(Map<String, dynamic> json, List<String> keys) {
  for (final key in keys) {
    if (json[key] is String) return (json[key] as String).trim();
  }
  return '';
}
