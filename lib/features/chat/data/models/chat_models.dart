// Intended path: lib/features/chat/data/models/chat_models.dart
//
// Chat + ChatMessage + MessageRole — the Firestore documents at
//   users/{userId}/chats/{chatId}          (Chat)
//   users/{userId}/chats/{chatId}/messages/{messageId}  (ChatMessage)
//
// Why here: there is no chat feature folder yet in dev_abdullah, and
// the PDF says to reuse an existing MessageRole enum or create a small
// one in the Chat feature. These three small, cohesive types live in
// one file — the same style as meal_analysis.dart, which holds
// MealAnalysis, Macros, MacrosPercent and Alternative in one file.
// FirestoreService (core) imports them the same way it already has to
// import MealAnalysis from a feature folder.
//
// Role rule: the ONLY valid roles are "user" and "ai". The enum makes
// that a compile-time rule in Dart; fromJson throws a FormatException
// on any other stored value, and the Firestore rules (firestore.rules)
// enforce the same rule on the server.

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';

/// The only two message roles allowed anywhere in the app.
enum MessageRole {
  user('user'),
  ai('ai');

  const MessageRole(this.value);

  /// The exact string stored in Firestore.
  final String value;

  static MessageRole fromString(String value) {
    return switch (value) {
      'user' => MessageRole.user,
      'ai' => MessageRole.ai,
      _ => throw FormatException('Unknown message role: $value'),
    };
  }
}

/// One chat row — users/{userId}/chats/{chatId}.
class Chat extends Equatable {
  const Chat({
    required this.id,
    required this.title,
    this.createdAt,
    this.updatedAt,
  });

  final String id;
  final String title;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  factory Chat.fromDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
    return Chat.fromJson(doc.data() ?? {}, id: doc.id);
  }

  factory Chat.fromJson(Map<String, dynamic> json, {required String id}) {
    return Chat(
      id: id,
      title: _parseString(json['title'], fallback: 'New chat'),
      createdAt: _parseDateTime(json['createdAt']),
      updatedAt: _parseDateTime(json['updatedAt']),
    );
  }

  /// Firestore map. `id` is the document ID and is not included.
  /// Callers override createdAt/updatedAt with server timestamps.
  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'createdAt':
          createdAt == null ? null : Timestamp.fromDate(createdAt!),
      'updatedAt':
          updatedAt == null ? null : Timestamp.fromDate(updatedAt!),
    };
  }

  @override
  List<Object?> get props => [id, title, createdAt, updatedAt];
}

/// One message — users/{userId}/chats/{chatId}/messages/{messageId}.
class ChatMessage extends Equatable {
  const ChatMessage({
    required this.id,
    required this.text,
    required this.role,
    this.createdAt,
  });

  final String id;
  final String text;
  final MessageRole role;
  final DateTime? createdAt;

  bool get isUser => role == MessageRole.user;

  factory ChatMessage.fromDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
    return ChatMessage.fromJson(doc.data() ?? {}, id: doc.id);
  }

  factory ChatMessage.fromJson(
    Map<String, dynamic> json, {
    required String id,
  }) {
    return ChatMessage(
      id: id,
      text: _parseString(json['text']),
      role: MessageRole.fromString(_parseString(json['role'])),
      createdAt: _parseDateTime(json['createdAt']),
    );
  }

  /// Firestore map. `id` is the document ID and is not included.
  Map<String, dynamic> toJson() {
    return {
      'text': text,
      'role': role.value,
      'createdAt':
          createdAt == null ? null : Timestamp.fromDate(createdAt!),
    };
  }

  @override
  List<Object?> get props => [id, text, role, createdAt];
}

String _parseString(dynamic value, {String fallback = ''}) {
  if (value == null) return fallback;
  final text = value.toString().trim();
  return text.isEmpty ? fallback : text;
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
