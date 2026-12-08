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

  factory DietaryPreferences.fromJson(Map<String, dynamic> json) {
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
      otherAllergy: json['other_allergy'] is String
          ? (json['other_allergy'] as String).trim()
          : '',
    );
  }
}
