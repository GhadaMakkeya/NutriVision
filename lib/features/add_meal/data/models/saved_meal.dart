// Intended path: lib/features/add_meal/data/models/saved_meal.dart
//
// SavedMeal — the Firestore document at users/{userId}/meals/{mealId}.
// It wraps a MealAnalysis (the AI result, which has no document ID and
// no image URL) with the Firestore-only fields: the document ID, the
// ImageBB image URL, and createdAt.
//
// Why a separate wrapper instead of adding fields to MealAnalysis?
// MealAnalysis is the AI response model — its fromJson/toJson must keep
// the snake_case AI keys (health_label, macros_percent, ...). The
// Firestore document uses camelCase field names (healthLabel,
// macrosPercent, ...). All camelCase <-> snake_case conversion lives
// in this file (_analysisToFirestoreMap / _normalizeMealMap), so
// meal_analysis.dart needed ONLY toJson additions and its fromJson
// behaviour is completely unchanged.

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';

import 'meal_analysis.dart';

class SavedMeal extends Equatable {
  const SavedMeal({
    required this.id,
    required this.analysis,
    this.imageUrl,
    this.createdAt,
  });

  /// Firestore document ID.
  final String id;

  /// The full AI analysis result.
  final MealAnalysis analysis;

  /// ImageBB URL of the meal photo, or null when there is none.
  final String? imageUrl;
  final DateTime? createdAt;

  factory SavedMeal.fromDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
    return SavedMeal.fromJson(doc.data() ?? {}, id: doc.id);
  }

  factory SavedMeal.fromJson(
    Map<String, dynamic> json, {
    required String id,
  }) {
    return SavedMeal(
      id: id,
      analysis: _analysisFromFirestore(json),
      imageUrl: _parseStringOrNull(json['imageUrl']),
      createdAt: _parseDateTime(json['createdAt']),
    );
  }

  /// Firestore document map (camelCase field names).
  /// `id` is the document ID and is not included. `createdAt` is null
  /// here when unknown — FirestoreService overrides it with a server
  /// timestamp when saving.
  Map<String, dynamic> toJson() {
    return {
      ..._analysisToFirestoreMap(analysis),
      'imageUrl': imageUrl,
      'createdAt':
          createdAt == null ? null : Timestamp.fromDate(createdAt!),
    };
  }

  @override
  List<Object?> get props => [id, analysis, imageUrl, createdAt];

  // ------------------------------------------------------------------
  // Firestore (camelCase) <-> AI JSON (snake_case) conversion.
  // ------------------------------------------------------------------

  /// Parses a Firestore meal document into a MealAnalysis by converting
  /// its camelCase fields back to the snake_case keys that
  /// MealAnalysis.fromJson expects. Unknown / missing fields fall back
  /// to the same zero-defaults as fromJson.
  static MealAnalysis _analysisFromFirestore(Map<String, dynamic> json) {
    return MealAnalysis.fromJson(_normalizeMealMap(json));
  }

  static Map<String, dynamic> _normalizeMealMap(
    Map<String, dynamic> data,
  ) {
    final macros = data['macros'];
    final macrosPercent = data['macrosPercent'];
    final alternatives = data['alternatives'];
    return {
      'name': data['name'],
      'calories': data['calories'],
      'health_label': data['healthLabel'],
      'image_query': data['imageQuery'],
      'macros': macros is Map
          ? {
              'protein_g': macros['proteinG'],
              'carbs_g': macros['carbsG'],
              'fat_g': macros['fatG'],
            }
          : null,
      'macros_percent': macrosPercent is Map
          ? {
              'protein': macrosPercent['protein'],
              'carbs': macrosPercent['carbs'],
              'fat': macrosPercent['fat'],
            }
          : null,
      'health_score': data['healthScore'],
      'health_headline': data['healthHeadline'],
      'health_summary': data['healthSummary'],
      'advice': data['advice'],
      'alternatives': alternatives is List
          ? alternatives
              .whereType<Map>()
              .map(
                (e) => _normalizeMealMap(Map<String, dynamic>.from(e)),
              )
              .toList()
          : null,
    };
  }

  /// Converts a MealAnalysis into the camelCase map stored in Firestore.
  /// Recipe alternatives are intentionally excluded from newly saved meals,
  /// while [_normalizeMealMap] retains backward compatibility for reading
  /// older documents that already contain `alternatives`.
  static Map<String, dynamic> _analysisToFirestoreMap(
    MealAnalysis analysis,
  ) {
    return {
      'name': analysis.name,
      'calories': analysis.calories,
      'healthLabel': analysis.healthLabel,
      'imageQuery': analysis.imageQuery,
      'macros': {
        'proteinG': analysis.macros.proteinG,
        'carbsG': analysis.macros.carbsG,
        'fatG': analysis.macros.fatG,
      },
      'macrosPercent': {
        'protein': analysis.macrosPercent.protein,
        'carbs': analysis.macrosPercent.carbs,
        'fat': analysis.macrosPercent.fat,
      },
      'healthScore': analysis.healthScore,
      'healthHeadline': analysis.healthHeadline,
      'healthSummary': analysis.healthSummary,
      'advice': analysis.advice,
    };
  }
}

String? _parseStringOrNull(dynamic value) {
  if (value == null) return null;
  final text = value.toString().trim();
  return text.isEmpty ? null : text;
}

DateTime? _parseDateTime(dynamic value) {
  if (value == null) return null;
  if (value is Timestamp) return value.toDate();
  if (value is DateTime) return value;
  if (value is String) return DateTime.tryParse(value);
  if (value is int) {
    return DateTime.fromMillisecondsSinceEpoch(value);
  }
  return null;
}
