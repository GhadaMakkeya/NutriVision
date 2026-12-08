import 'dart:convert';

import 'package:nutrivision/core/error/failure_code.dart';
import 'package:nutrivision/core/services/firebase/firestore_service.dart';
import 'package:nutrivision/core/utils/app_logger.dart';
import 'package:nutrivision/core/utils/cach_helper.dart';
import 'package:nutrivision/features/auth/data/repos/auth_repository.dart';

import '../models/dietary_preferences.dart';

/// Coordinates Firestore persistence with a per-account local read cache.
class DietaryPreferencesStore {
  DietaryPreferencesStore(this._cache, this._firestore, this._authRepository);

  /// The former global key is intentionally left unused. It has no owner UID,
  /// so importing it automatically could attach one account's data to another.
  static const storageKey = 'nutrivision_dietary_preferences';

  final CachHelper _cache;
  final FirestoreService _firestore;
  final AuthRepository _authRepository;

  Future<DietaryPreferences> load() async {
    final userId = _requireUserId();
    try {
      final preferences = await _firestore.getDietaryPreferences(userId);
      await _writeUserCache(userId, preferences);
      return preferences;
    } on FirestoreServiceException catch (error) {
      if (error.code == FailureCode.network ||
          error.code == FailureCode.timeout) {
        final cached = await _readUserCache(userId);
        if (cached != null) return cached;
      }
      rethrow;
    }
  }

  Future<void> save(DietaryPreferences preferences) async {
    final userId = _requireUserId();
    await _firestore.saveDietaryPreferences(
      userId: userId,
      preferences: preferences,
    );
    await _writeUserCache(userId, preferences);
  }

  String _requireUserId() {
    final userId = _authRepository.currentUser?.uid.trim();
    if (userId == null || userId.isEmpty) {
      throw const FirestoreServiceException(
        code: FailureCode.unauthorized,
        debugDetails: 'A signed-in user is required for dietary preferences.',
      );
    }
    return userId;
  }

  String _userCacheKey(String userId) => '$storageKey.$userId';

  Future<DietaryPreferences?> _readUserCache(String userId) async {
    try {
      final raw = await _cache.getString(_userCacheKey(userId));
      if (raw.isEmpty) return null;
      final decoded = jsonDecode(raw);
      if (decoded is! Map) return null;
      return DietaryPreferences.fromJson(Map<String, dynamic>.from(decoded));
    } catch (error) {
      AppLogger.log(
        'Could not read the local preferences cache: $error',
        name: 'DietaryPreferencesStore',
      );
      return null;
    }
  }

  Future<void> _writeUserCache(
    String userId,
    DietaryPreferences preferences,
  ) async {
    try {
      await _cache.setData(
        _userCacheKey(userId),
        jsonEncode(preferences.toJson()),
      );
    } catch (error) {
      // A cache failure must not turn a successful Firestore save into failure.
      AppLogger.log(
        'Could not write the local preferences cache: $error',
        name: 'DietaryPreferencesStore',
      );
    }
  }
}
