import 'dart:convert';

import 'package:nutrivision/core/utils/cach_helper.dart';
import '../models/dietary_preferences.dart';

class DietaryPreferencesStore {
  DietaryPreferencesStore(this._cache);

  static const storageKey = 'nutrivision_dietary_preferences';

  final CachHelper _cache;

  Future<DietaryPreferences> load() async {
    try {
      final raw = await _cache.getString(storageKey);
      if (raw.isEmpty) return const DietaryPreferences();
      final decoded = jsonDecode(raw);
      if (decoded is! Map) return const DietaryPreferences();
      return DietaryPreferences.fromJson(Map<String, dynamic>.from(decoded));
    } on FormatException {
      return const DietaryPreferences();
    }
  }

  Future<void> save(DietaryPreferences preferences) async {
    await _cache.setData(storageKey, jsonEncode(preferences.toJson()));
  }
}
