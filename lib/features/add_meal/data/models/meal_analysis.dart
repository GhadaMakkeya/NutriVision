import 'package:equatable/equatable.dart';

class MealAnalysis extends Equatable {
  const MealAnalysis({
    this.name = '',
    this.calories = 0,
    this.healthLabel = '',
    this.imageQuery = '',
    this.imageUrl = '',
    this.imageAuthor = '',
    this.imageAuthorUrl = '',
    this.imageSourceUrl = '',
    this.macros = const Macros(),
    this.macrosPercent = const MacrosPercent(),
    this.healthScore = 0,
    this.healthHeadline = '',
    this.healthSummary = '',
    this.advice = const [],
    this.alternatives = const [],
  });

  final String name;
  final num calories;
  final String healthLabel;
  final String imageQuery;
  final String imageUrl;
  final String imageAuthor;
  final String imageAuthorUrl;
  final String imageSourceUrl;
  final Macros macros;
  final MacrosPercent macrosPercent;
  final double healthScore;
  final String healthHeadline;
  final String healthSummary;
  final List<String> advice;
  final List<Alternative> alternatives;

  factory MealAnalysis.fromJson(Map<String, dynamic> json) {
    final macrosRaw = json['macros'];
    final macrosPercentRaw = json['macros_percent'];
    final adviceRaw = json['advice'];
    final alternativesRaw = json['alternatives'];

    return MealAnalysis(
      name: _parseString(json['name']),
      calories: _parseNum(json['calories']),
      healthLabel: _parseString(json['health_label']),
      imageQuery: _parseString(json['image_query']),
      imageUrl: _parseString(json['image_url']),
      imageAuthor: _parseString(json['image_author']),
      imageAuthorUrl: _parseString(json['image_author_url']),
      imageSourceUrl: _parseString(json['image_source_url']),
      macros: macrosRaw is Map
          ? Macros.fromJson(Map<String, dynamic>.from(macrosRaw))
          : const Macros(),
      macrosPercent: macrosPercentRaw is Map
          ? MacrosPercent.fromJson(Map<String, dynamic>.from(macrosPercentRaw))
          : const MacrosPercent(),
      healthScore: _parseNum(json['health_score']).toDouble(),
      healthHeadline: _parseString(json['health_headline']),
      healthSummary: _parseString(json['health_summary']),
      advice: adviceRaw is List
          ? adviceRaw
                .map((e) => e?.toString().trim() ?? '')
                .where((e) => e.isNotEmpty)
                .toList()
          : const [],
      alternatives: alternativesRaw is List
          ? alternativesRaw
                .whereType<Map>()
                .map((e) => Alternative.fromJson(Map<String, dynamic>.from(e)))
                .toList()
          : const [],
    );
  }

  /// Returns a copy of this meal analysis without recipe alternatives,
  /// suitable for persisting only the analyzed meal to Firestore.
  MealAnalysis withoutAlternatives() {
    if (alternatives.isEmpty && runtimeType == MealAnalysis) {
      return this;
    }
    return MealAnalysis(
      name: name,
      calories: calories,
      healthLabel: healthLabel,
      imageQuery: imageQuery,
      imageUrl: imageUrl,
      imageAuthor: imageAuthor,
      imageAuthorUrl: imageAuthorUrl,
      imageSourceUrl: imageSourceUrl,
      macros: macros,
      macrosPercent: macrosPercent,
      healthScore: healthScore,
      healthHeadline: healthHeadline,
      healthSummary: healthSummary,
      advice: advice,
      alternatives: const [],
    );
  }

  /// Serializes back to the same snake_case AI JSON shape that
  /// [fromJson] reads, so a round-trip preserves every field.
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'calories': calories,
      'health_label': healthLabel,
      'image_query': imageQuery,
      'macros': macros.toJson(),
      'macros_percent': macrosPercent.toJson(),
      'health_score': healthScore,
      'health_headline': healthHeadline,
      'health_summary': healthSummary,
      'advice': advice,
      'alternatives': alternatives.map((e) => e.toJson()).toList(),
    };
  }

  @override
  List<Object?> get props => [
    name,
    calories,
    healthLabel,
    imageQuery,
    imageUrl,
    imageAuthor,
    imageAuthorUrl,
    imageSourceUrl,
    macros,
    macrosPercent,
    healthScore,
    healthHeadline,
    healthSummary,
    advice,
    alternatives,
  ];
}

class Macros extends Equatable {
  const Macros({this.proteinG = 0, this.carbsG = 0, this.fatG = 0});

  final num proteinG;
  final num carbsG;
  final num fatG;

  factory Macros.fromJson(Map<String, dynamic> json) {
    return Macros(
      proteinG: _parseNum(json['protein_g']),
      carbsG: _parseNum(json['carbs_g']),
      fatG: _parseNum(json['fat_g']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'protein_g': proteinG,
      'carbs_g': carbsG,
      'fat_g': fatG,
    };
  }

  @override
  List<Object?> get props => [proteinG, carbsG, fatG];
}

class MacrosPercent extends Equatable {
  const MacrosPercent({this.protein = 0, this.carbs = 0, this.fat = 0});

  final num protein;
  final num carbs;
  final num fat;

  factory MacrosPercent.fromJson(Map<String, dynamic> json) {
    return MacrosPercent(
      protein: _parseNum(json['protein']),
      carbs: _parseNum(json['carbs']),
      fat: _parseNum(json['fat']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'protein': protein,
      'carbs': carbs,
      'fat': fat,
    };
  }

  @override
  List<Object?> get props => [protein, carbs, fat];
}

/// An alternative meal suggestion. Shares the same shape as [MealAnalysis]
/// (rich response) but falls back to sensible zero-defaults when the server
/// only returns `name`, `calories`, and `image_query`.
class Alternative extends MealAnalysis {
  const Alternative({
    super.name,
    super.calories,
    super.healthLabel,
    super.imageQuery,
    super.imageUrl,
    super.imageAuthor,
    super.imageAuthorUrl,
    super.imageSourceUrl,
    super.macros,
    super.macrosPercent,
    super.healthScore,
    super.healthHeadline,
    super.healthSummary,
    super.advice,
    super.alternatives,
  });

  factory Alternative.fromJson(Map<String, dynamic> json) {
    // Reuse MealAnalysis.fromJson for full rich parsing; override only the
    // fallback name so a missing name shows an empty string (not 'Analyzed Meal').
    final base = MealAnalysis.fromJson({
      ...json,
      // Ensure alternatives list is never recursive to avoid infinite nesting.
      'alternatives': const <dynamic>[],
    });
    return Alternative(
      name: _parseString(json['name']),
      calories: base.calories,
      healthLabel: base.healthLabel,
      imageQuery: base.imageQuery,
      imageUrl: base.imageUrl,
      imageAuthor: base.imageAuthor,
      imageAuthorUrl: base.imageAuthorUrl,
      imageSourceUrl: base.imageSourceUrl,
      macros: base.macros,
      macrosPercent: base.macrosPercent,
      healthScore: base.healthScore,
      healthHeadline: base.healthHeadline,
      healthSummary: base.healthSummary,
      advice: base.advice,
      alternatives: const [],
    );
  }
}

String _parseString(dynamic value, {String fallback = ''}) {
  if (value == null) return fallback;
  final text = value.toString().trim();
  return text.isEmpty ? fallback : text;
}

num _parseNum(dynamic value, {num fallback = 0}) {
  if (value == null) return fallback;
  if (value is num) return value;
  if (value is String) {
    final parsed = num.tryParse(value.trim());
    if (parsed != null) return parsed;
  }
  return fallback;
}
