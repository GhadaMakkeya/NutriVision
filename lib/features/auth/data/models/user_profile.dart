// Intended path: lib/features/auth/data/models/user_profile.dart
//
// UserProfile — the Firestore document at users/{userId}.
// The document ID IS the Firebase Auth UID, so the model keeps it as
// `id` but toJson() does not include it (the ID lives in the path).
//
// Why here and not in core: the profile belongs to the auth feature —
// it is the stored form of the logged-in user, next to
// AuthRepositoryImpl. FirestoreService (core) imports it the same way
// it already has to import MealAnalysis from a feature folder, so this
// does not introduce a new layering direction.

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';

class UserProfile extends Equatable {
  const UserProfile({
    required this.id,
    required this.name,
    required this.email,
    this.imageUrl,
    this.createdAt,
    this.updatedAt,
  });

  /// Firebase Auth UID (also the document ID).
  final String id;
  final String name;
  final String email;

  /// ImageBB URL of the profile picture, or null when not set.
  final String? imageUrl;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  factory UserProfile.fromDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
    return UserProfile.fromJson(doc.data() ?? {}, id: doc.id);
  }

  factory UserProfile.fromJson(
    Map<String, dynamic> json, {
    required String id,
  }) {
    return UserProfile(
      id: id,
      name: _parseString(json['name']),
      email: _parseString(json['email']),
      imageUrl: _parseStringOrNull(json['imageUrl']),
      createdAt: _parseDateTime(json['createdAt']),
      updatedAt: _parseDateTime(json['updatedAt']),
    );
  }

  /// Firestore map. `id` is intentionally NOT included — it is the
  /// document ID. Callers that need a server timestamp (create/update)
  /// override createdAt/updatedAt after calling toJson().
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'imageUrl': imageUrl,
      'createdAt':
          createdAt == null ? null : Timestamp.fromDate(createdAt!),
      'updatedAt':
          updatedAt == null ? null : Timestamp.fromDate(updatedAt!),
    };
  }

  UserProfile copyWith({
    String? name,
    String? email,
    String? imageUrl,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return UserProfile(
      id: id,
      name: name ?? this.name,
      email: email ?? this.email,
      imageUrl: imageUrl ?? this.imageUrl,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props =>
      [id, name, email, imageUrl, createdAt, updatedAt];
}

String _parseString(dynamic value, {String fallback = ''}) {
  if (value == null) return fallback;
  final text = value.toString().trim();
  return text.isEmpty ? fallback : text;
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
