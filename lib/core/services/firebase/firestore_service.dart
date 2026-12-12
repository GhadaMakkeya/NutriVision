// Intended path: lib/core/services/firebase/firestore_service.dart
//
// FirestoreService — the only place in the app that talks to Cloud
// Firestore directly. Independent of Cubits and widgets.
//
// Structure (exactly as required):
//   users/{userId}
//     name, email, imageUrl, dietaryPreferences, createdAt, updatedAt
//   users/{userId}/meals/{mealId}
//     name, calories, healthLabel, imageQuery, macros, macrosPercent,
//     healthScore, healthHeadline, healthSummary, advice,
//     imageUrl, createdAt
//   users/{userId}/chats/{chatId}
//     title, createdAt, updatedAt
//   users/{userId}/chats/{chatId}/messages/{messageId}
//     text, role ("user" | "ai"), createdAt
//
// Error handling — same split as the rest of the repo:
//   * This service THROWS a typed FirestoreServiceException carrying a
//     FailureCode (same pattern as MealAnalysisException in
//     MealAnalysisService). It never returns AppResult.
//   * Repositories / Cubits catch it and convert it to AppResult with
//     FirestoreFailureMapper (lib/core/error/mappers/
//     firestore_failure_mapper.dart), exactly like AddMealRepositoryImpl
//     converts MealAnalysisException and AuthRepositoryImpl converts
//     FirebaseAuthException. Raw FirebaseException never reaches UI.
//   * No new FailureCode values were needed — every case reuses an
//     existing code (see _mapFirebaseException).
//
// Notes:
//   * createdAt / updatedAt are written with FieldValue.serverTimestamp().
//     updateUserProfile never writes createdAt, so the original value is
//     preserved.
//   * Meal documents use camelCase Firestore field names (healthLabel,
//     macrosPercent, ...). MealAnalysis itself keeps its snake_case AI
//     JSON keys (health_label, macros_percent, ...) in toJson/fromJson.
//     The camelCase <-> snake_case conversion lives in SavedMeal
//     (lib/features/add_meal/data/models/saved_meal.dart), NOT in
//     MealAnalysis, so fromJson behaviour is unchanged.
//   * deleteChat deletes the messages subcollection in batches of 500
//     (the Firestore batch-write limit). For very large chats prefer a
//     backend recursive delete (Cloud Function / firebase-tools) instead
//     of looping from the client.

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:nutrivision/core/error/failure_code.dart';
import 'package:nutrivision/features/add_meal/data/models/meal_analysis.dart';
import 'package:nutrivision/features/add_meal/data/models/saved_meal.dart';
import 'package:nutrivision/features/auth/data/models/user_profile.dart';
import 'package:nutrivision/features/ai_chat/domain/models/chat_models.dart';
import 'package:nutrivision/features/dietary_preferences/data/models/dietary_preferences.dart';

/// Typed error thrown by [FirestoreService].
/// Mirrors [MealAnalysisException] in MealAnalysisService.
class FirestoreServiceException implements Exception {
  const FirestoreServiceException({
    required this.code,
    this.statusCode,
    this.debugDetails,
  });

  final FailureCode code;
  final int? statusCode;

  /// Diagnostic information for logs only. Never shown to users.
  final String? debugDetails;

  @override
  String toString() =>
      'FirestoreServiceException($code, statusCode: $statusCode, '
      'debugDetails: $debugDetails)';
}

class FirestoreService {
  FirestoreService({FirebaseFirestore? firestore})
    : _db = firestore ?? FirebaseFirestore.instance;

  final FirebaseFirestore _db;
  final Map<String, bool> _initialSetupCache = {};

  // ------------------------------------------------------------------
  // Collection / document references
  // ------------------------------------------------------------------

  DocumentReference<Map<String, dynamic>> _userDoc(String userId) =>
      _db.collection('users').doc(userId);

  CollectionReference<Map<String, dynamic>> _meals(String userId) =>
      _userDoc(userId).collection('meals');

  CollectionReference<Map<String, dynamic>> _chats(String userId) =>
      _userDoc(userId).collection('chats');

  CollectionReference<Map<String, dynamic>> _messages(
    String userId,
    String chatId,
  ) => _chats(userId).doc(chatId).collection('messages');

  // ------------------------------------------------------------------
  // User profile
  // ------------------------------------------------------------------

  /// Creates or merges profile fields into the document for [userId].
  /// [userId] must be the Firebase Auth UID.
  Future<void> createUserProfile({
    required String userId,
    required String name,
    required String email,
    String? imageUrl,
    bool? initialSetupComplete,
  }) async {
    final uid = _requireId(userId, 'userId');
    final trimmedName = name.trim();
    final trimmedEmail = email.trim();
    if (trimmedName.isEmpty || trimmedEmail.isEmpty) {
      throw const FirestoreServiceException(
        code: FailureCode.invalidInput,
        debugDetails: 'name and email must not be empty.',
      );
    }
    final data = <String, dynamic>{
      'name': trimmedName,
      'email': trimmedEmail,
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    };
    final trimmedImageUrl = imageUrl?.trim();
    if (trimmedImageUrl != null && trimmedImageUrl.isNotEmpty) {
      data['imageUrl'] = trimmedImageUrl;
    }
    if (initialSetupComplete != null) {
      data['initialSetupComplete'] = initialSetupComplete;
      _initialSetupCache[uid] = initialSetupComplete;
    }
    return _guard(() => _userDoc(uid).set(data, SetOptions(merge: true)));
  }

  /// A missing profile is pending setup; a missing flag on an existing
  /// profile belongs to an account created before onboarding existed.
  Future<bool> hasCompletedInitialSetup(String userId) async {
    final uid = _requireId(userId, 'userId');
    final cached = _initialSetupCache[uid];
    if (cached != null) return cached;

    try {
      final completed = await _guard(() async {
        final snapshot = await _userDoc(uid).get();
        if (!snapshot.exists) return false;
        final value = snapshot.data()?['initialSetupComplete'];
        return value is bool ? value : true;
      });
      _initialSetupCache[uid] = completed;
      return completed;
    } catch (_) {
      // Keep existing users from being blocked when the profile is offline.
      return true;
    }
  }

  /// Keeps first-time Google sign-ins gated while their profile is created.
  void markInitialSetupPending(String userId) {
    _initialSetupCache[_requireId(userId, 'userId')] = false;
  }

  /// Persists the pending flag on an already existing profile document.
  Future<void> persistInitialSetupPending(String userId) async {
    final uid = _requireId(userId, 'userId');
    await _guard(
      () => _userDoc(uid).set({
        'initialSetupComplete': false,
        'updatedAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true)),
    );
    _initialSetupCache[uid] = false;
  }

  /// Stores the calorie goal and marks the two first-run steps as complete.
  Future<void> completeInitialSetup({
    required String userId,
    required int dailyCalorieTarget,
  }) async {
    final uid = _requireId(userId, 'userId');
    if (dailyCalorieTarget < 1000 || dailyCalorieTarget > 5000) {
      throw const FirestoreServiceException(
        code: FailureCode.invalidInput,
        debugDetails: 'dailyCalorieTarget must be between 1000 and 5000.',
      );
    }
    await _guard(
      () => _userDoc(uid).set({
        'dailyCalorieTarget': dailyCalorieTarget,
        'initialSetupComplete': true,
        'updatedAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true)),
    );
    _initialSetupCache[uid] = true;
  }

  /// Updates the saved daily target without changing onboarding status.
  Future<void> updateDailyCalorieTarget({
    required String userId,
    required int dailyCalorieTarget,
  }) async {
    final uid = _requireId(userId, 'userId');
    if (dailyCalorieTarget < 1000 || dailyCalorieTarget > 5000) {
      throw const FirestoreServiceException(
        code: FailureCode.invalidInput,
        debugDetails: 'dailyCalorieTarget must be between 1000 and 5000.',
      );
    }
    await _guard(
      () => _userDoc(uid).set({
        'dailyCalorieTarget': dailyCalorieTarget,
        'updatedAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true)),
    );
  }

  /// Returns the profile for [userId], or null when it does not exist.
  Future<UserProfile?> getUserProfile(String userId) async {
    final uid = _requireId(userId, 'userId');
    return _guard(() async {
      final snapshot = await _userDoc(uid).get();
      if (!snapshot.exists) return null;
      return UserProfile.fromDoc(snapshot);
    });
  }

  /// Live stream of the user's profile document.
  Stream<UserProfile?> watchUserProfile(String userId) {
    final uid = _requireId(userId, 'userId');
    return _userDoc(uid)
        .snapshots()
        .map(
          (snapshot) => snapshot.exists ? UserProfile.fromDoc(snapshot) : null,
        )
        .handleError(_throwMapped);
  }

  /// Updates name and/or image URL. At least one field must be given.
  /// The original `createdAt` is preserved: this method never writes it.
  Future<void> updateUserProfile({
    required String userId,
    String? name,
    String? imageUrl,
  }) async {
    final uid = _requireId(userId, 'userId');
    final trimmedName = name?.trim();
    final trimmedImageUrl = imageUrl?.trim();
    if ((trimmedName == null || trimmedName.isEmpty) &&
        (trimmedImageUrl == null || trimmedImageUrl.isEmpty)) {
      throw const FirestoreServiceException(
        code: FailureCode.invalidInput,
        debugDetails: 'Provide a name and/or an imageUrl to update.',
      );
    }
    final updates = <String, dynamic>{
      'updatedAt': FieldValue.serverTimestamp(),
    };
    if (trimmedName != null && trimmedName.isNotEmpty) {
      updates['name'] = trimmedName;
    }
    if (trimmedImageUrl != null && trimmedImageUrl.isNotEmpty) {
      updates['imageUrl'] = trimmedImageUrl;
    }
    return _guard(() => _userDoc(uid).set(updates, SetOptions(merge: true)));
  }

  /// Returns dietary preferences for [userId], or empty preferences when the
  /// user document or its dietaryPreferences field does not exist.
  Future<DietaryPreferences> getDietaryPreferences(String userId) async {
    final uid = _requireId(userId, 'userId');
    return _guard(() async {
      final snapshot = await _userDoc(uid).get();
      final value = snapshot.data()?['dietaryPreferences'];
      if (value is! Map) return const DietaryPreferences();
      return DietaryPreferences.fromFirestoreMap(
        Map<String, dynamic>.from(value),
      );
    });
  }

  /// Saves dietary preferences without replacing other user profile fields.
  Future<void> saveDietaryPreferences({
    required String userId,
    required DietaryPreferences preferences,
  }) async {
    final uid = _requireId(userId, 'userId');
    final updates = <String, dynamic>{
      'dietaryPreferences': preferences.toFirestoreMap(),
      'updatedAt': FieldValue.serverTimestamp(),
    };
    if (_initialSetupCache[uid] == false) {
      updates['initialSetupComplete'] = false;
    }
    return _guard(() => _userDoc(uid).set(updates, SetOptions(merge: true)));
  }

  /// Returns notification settings for [userId], defaulting missing values
  /// to enabled.
  Future<Map<String, bool>> getNotificationSettings(String userId) async {
    final uid = _requireId(userId, 'userId');
    return _guard(() async {
      final snapshot = await _userDoc(uid).get();
      final value = snapshot.data()?['notificationSettings'];
      final settings = value is Map
          ? Map<String, dynamic>.from(value)
          : <String, dynamic>{};

      bool readSetting(String key) =>
          settings[key] is bool ? settings[key] as bool : true;

      return {
        'mealReminders': readSetting('mealReminders'),
        'waterReminders': readSetting('waterReminders'),
        'weeklySummary': readSetting('weeklySummary'),
      };
    });
  }

  /// Saves notification settings without replacing other user profile fields.
  Future<void> saveNotificationSettings({
    required String userId,
    required Map<String, bool> settings,
  }) async {
    final uid = _requireId(userId, 'userId');
    return _guard(
      () => _userDoc(uid).set({
        'notificationSettings': {
          'mealReminders': settings['mealReminders'] ?? true,
          'waterReminders': settings['waterReminders'] ?? true,
          'weeklySummary': settings['weeklySummary'] ?? true,
        },
        'updatedAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true)),
    );
  }

  // ------------------------------------------------------------------
  // Meals
  // ------------------------------------------------------------------

  /// Saves a complete [MealAnalysis] under
  /// users/{userId}/meals/{mealId} and returns the meal document ID.
  /// Pass [mealId] only to overwrite a known document; otherwise a new
  /// ID is generated. [imageUrl] must be an ImageBB URL — never bytes.
  /// `createdAt` is set with a server timestamp.
  Future<String> saveMeal({
    required String userId,
    required MealAnalysis analysis,
    String? imageUrl,
    String? mealId,
  }) async {
    final uid = _requireId(userId, 'userId');
    return _guard(() async {
      final trimmedMealId = mealId?.trim();
      final docRef = trimmedMealId != null && trimmedMealId.isNotEmpty
          ? _meals(uid).doc(trimmedMealId)
          : _meals(uid).doc();
      final saved = SavedMeal(
        id: docRef.id,
        analysis: analysis.withoutAlternatives(),
        imageUrl: imageUrl?.trim().isEmpty ?? true ? null : imageUrl!.trim(),
      );
      await docRef.set({
        ...saved.toJson(),
        // Server timestamp wins over the (null) value in toJson().
        'createdAt': FieldValue.serverTimestamp(),
      });
      return docRef.id;
    });
  }

  /// Returns the saved meal, or null when the document does not exist.
  Future<SavedMeal?> getMeal({
    required String userId,
    required String mealId,
  }) async {
    final uid = _requireId(userId, 'userId');
    final mid = _requireId(mealId, 'mealId');
    return _guard(() async {
      final snapshot = await _meals(uid).doc(mid).get();
      if (!snapshot.exists) return null;
      return SavedMeal.fromDoc(snapshot);
    });
  }

  /// Live stream of the user's meals, newest first.
  Stream<List<SavedMeal>> watchMeals(String userId) {
    final uid = _requireId(userId, 'userId');
    return _meals(uid)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snap) => snap.docs.map(SavedMeal.fromDoc).toList())
        .handleError(_throwMapped);
  }

  /// Deletes one meal document.
  Future<void> deleteMeal({
    required String userId,
    required String mealId,
  }) async {
    final uid = _requireId(userId, 'userId');
    final mid = _requireId(mealId, 'mealId');
    return _guard(() => _meals(uid).doc(mid).delete());
  }

  // ------------------------------------------------------------------
  // Chats
  // ------------------------------------------------------------------

  /// Creates a chat under users/{userId}/chats and returns its ID.
  Future<String> createChat({
    required String userId,
    required String title,
  }) async {
    final uid = _requireId(userId, 'userId');
    final trimmedTitle = title.trim();
    if (trimmedTitle.isEmpty) {
      throw const FirestoreServiceException(
        code: FailureCode.invalidInput,
        debugDetails: 'Chat title must not be empty.',
      );
    }
    return _guard(() async {
      final docRef = _chats(uid).doc();
      await docRef.set({
        'title': trimmedTitle,
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      });
      return docRef.id;
    });
  }

  /// Returns the chat, or null when it does not exist.
  Future<Chat?> getChat({
    required String userId,
    required String chatId,
  }) async {
    final uid = _requireId(userId, 'userId');
    final cid = _requireId(chatId, 'chatId');
    return _guard(() async {
      final snapshot = await _chats(uid).doc(cid).get();
      if (!snapshot.exists) return null;
      return Chat.fromDoc(snapshot);
    });
  }

  /// Live stream of the user's chats, most recently active first.
  Stream<List<Chat>> watchChats(String userId) {
    final uid = _requireId(userId, 'userId');
    return _chats(uid)
        .orderBy('updatedAt', descending: true)
        .snapshots()
        .map((snap) => snap.docs.map(Chat.fromDoc).toList())
        .handleError(_throwMapped);
  }

  /// Updates the chat title and bumps `updatedAt`.
  Future<void> updateChatTitle({
    required String userId,
    required String chatId,
    required String title,
  }) async {
    final uid = _requireId(userId, 'userId');
    final cid = _requireId(chatId, 'chatId');
    final trimmedTitle = title.trim();
    if (trimmedTitle.isEmpty) {
      throw const FirestoreServiceException(
        code: FailureCode.invalidInput,
        debugDetails: 'Chat title must not be empty.',
      );
    }
    return _guard(
      () => _chats(uid).doc(cid).update({
        'title': trimmedTitle,
        'updatedAt': FieldValue.serverTimestamp(),
      }),
    );
  }

  /// Deletes a chat and all of its messages.
  /// Messages are deleted in batches of 500 (the Firestore batch-write
  /// limit), page by page. For very large chats prefer a backend
  /// recursive delete (Cloud Function / firebase-tools) instead.
  Future<void> deleteChat({
    required String userId,
    required String chatId,
  }) async {
    final uid = _requireId(userId, 'userId');
    final cid = _requireId(chatId, 'chatId');
    return _guard(() async {
      final messagesRef = _messages(uid, cid);
      while (true) {
        final snapshot = await messagesRef.limit(500).get();
        if (snapshot.docs.isEmpty) break;
        final batch = _db.batch();
        for (final doc in snapshot.docs) {
          batch.delete(doc.reference);
        }
        await batch.commit();
        if (snapshot.docs.length < 500) break;
      }
      await _chats(uid).doc(cid).delete();
    });
  }

  // ------------------------------------------------------------------
  // Messages
  // ------------------------------------------------------------------

  /// Adds a message to a chat and bumps the chat's `updatedAt` in the
  /// same batch. Returns the new message document ID.
  /// [role] is a [MessageRole] enum, so only "user" and "ai" can ever be
  /// stored. Throws [FailureCode.notFound] when the chat does not exist.
  Future<String> sendMessage({
    required String userId,
    required String chatId,
    required String text,
    required MessageRole role,
  }) async {
    final uid = _requireId(userId, 'userId');
    final cid = _requireId(chatId, 'chatId');
    final trimmedText = text.trim();
    if (trimmedText.isEmpty) {
      throw const FirestoreServiceException(
        code: FailureCode.invalidInput,
        debugDetails: 'Message text must not be empty.',
      );
    }
    return _guard(() async {
      final chatRef = _chats(uid).doc(cid);
      final chatSnap = await chatRef.get();
      if (!chatSnap.exists) {
        throw const FirestoreServiceException(
          code: FailureCode.notFound,
          debugDetails: 'Chat does not exist.',
        );
      }
      final messageRef = _messages(uid, cid).doc();
      final batch = _db.batch();
      batch.set(messageRef, {
        'text': trimmedText,
        'role': role.value,
        'createdAt': FieldValue.serverTimestamp(),
      });
      batch.update(chatRef, {'updatedAt': FieldValue.serverTimestamp()});
      await batch.commit();
      return messageRef.id;
    });
  }

  /// Live stream of a chat's messages, oldest first (chronological).
  Stream<List<ChatMessage>> watchMessages({
    required String userId,
    required String chatId,
  }) {
    final uid = _requireId(userId, 'userId');
    final cid = _requireId(chatId, 'chatId');
    return _messages(uid, cid)
        .orderBy('createdAt')
        .snapshots()
        .map((snap) => snap.docs.map(ChatMessage.fromDoc).toList())
        .handleError(_throwMapped);
  }

  // ------------------------------------------------------------------
  // Validation + error mapping
  // ------------------------------------------------------------------

  String _requireId(String value, String fieldName) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) {
      throw FirestoreServiceException(
        code: FailureCode.invalidInput,
        debugDetails: '$fieldName must not be empty.',
      );
    }
    return trimmed;
  }

  /// Runs [run] and converts any Firestore / parsing error into a
  /// typed [FirestoreServiceException]. Already-typed exceptions pass
  /// through untouched.
  Future<T> _guard<T>(Future<T> Function() run) async {
    try {
      return await run();
    } on FirestoreServiceException {
      rethrow;
    } on FirebaseException catch (e) {
      throw _mapFirebaseException(e);
    } on FormatException catch (e) {
      throw FirestoreServiceException(
        code: FailureCode.invalidResponse,
        debugDetails: e.message,
      );
    } catch (e) {
      throw FirestoreServiceException(
        code: FailureCode.unknown,
        debugDetails: e.toString(),
      );
    }
  }

  /// Error handler for streams: maps the error and rethrows it so the
  /// StreamBuilder / Cubit sees a typed exception, not a raw one.
  void _throwMapped(Object error, StackTrace stackTrace) {
    throw _mapError(error);
  }

  FirestoreServiceException _mapError(Object error) {
    if (error is FirestoreServiceException) return error;
    if (error is FirebaseException) return _mapFirebaseException(error);
    if (error is FormatException) {
      return FirestoreServiceException(
        code: FailureCode.invalidResponse,
        debugDetails: error.message,
      );
    }
    return FirestoreServiceException(
      code: FailureCode.unknown,
      debugDetails: error.toString(),
    );
  }

  FirestoreServiceException _mapFirebaseException(FirebaseException e) {
    final code = switch (e.code) {
      'permission-denied' => FailureCode.forbidden,
      'unauthenticated' => FailureCode.unauthorized,
      'not-found' => FailureCode.notFound,
      'unavailable' => FailureCode.network,
      'deadline-exceeded' => FailureCode.timeout,
      'resource-exhausted' => FailureCode.rateLimited,
      'invalid-argument' => FailureCode.invalidInput,
      'cancelled' => FailureCode.cancelled,
      _ => FailureCode.unknown,
    };
    return FirestoreServiceException(
      code: code,
      debugDetails: 'FirebaseException: ${e.code}',
    );
  }
}
