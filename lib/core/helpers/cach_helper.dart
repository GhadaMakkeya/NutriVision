import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';


class CachHelper {
  CachHelper();

  static const FlutterSecureStorage _secureStorage =
      FlutterSecureStorage();


  static Future<SharedPreferences> get _preferences =>
      SharedPreferences.getInstance();

  
  Future<bool> setData(String key, Object? value) async {
    final prefs = await _preferences;

    if (value == null) {
      return prefs.remove(key);
    }

    if (value is String) {
      return prefs.setString(key, value);
    }

    if (value is int) {
      return prefs.setInt(key, value);
    }

    if (value is double) {
      return prefs.setDouble(key, value);
    }

    if (value is bool) {
      return prefs.setBool(key, value);
    }

    if (value is List<String>) {
      return prefs.setStringList(key, value);
    }

    throw ArgumentError.value(
      value,
      'value',
      'Unsupported SharedPreferences value type.',
    );
  }

  /// Gets a bool value, defaulting to false when the key is absent.
  Future<bool> getBool(
    String key, {
    bool defaultValue = false,
  }) async {
    final prefs = await _preferences;
    return prefs.getBool(key) ?? defaultValue;
  }

  /// Gets an int value, defaulting to zero when the key is absent.
  Future<int> getInt(
    String key, {
    int defaultValue = 0,
  }) async {
    final prefs = await _preferences;
    return prefs.getInt(key) ?? defaultValue;
  }

  /// Gets a double value, defaulting to zero when the key is absent.
  Future<double> getDouble(
    String key, {
    double defaultValue = 0.0,
  }) async {
    final prefs = await _preferences;
    return prefs.getDouble(key) ?? defaultValue;
  }

  /// Gets a String value, defaulting to an empty string when absent.
  Future<String> getString(
    String key, {
    String defaultValue = '',
  }) async {
    final prefs = await _preferences;
    return prefs.getString(key) ?? defaultValue;
  }

  /// Gets a list of strings, defaulting to an empty list when absent.
  Future<List<String>> getStringList(
    String key, {
    List<String> defaultValue = const <String>[],
  }) async {
    final prefs = await _preferences;
    return prefs.getStringList(key) ?? defaultValue;
  }

  /// Removes a value by key.
  Future<bool> removeData(String key) async {
    final prefs = await _preferences;
    return prefs.remove(key);
  }

  
  Future<bool> clearAllData() async {
    final prefs = await _preferences;
    return prefs.clear();
  }

  // ---------------------------------------------------------------------------
  // FlutterSecureStorage
  // ---------------------------------------------------------------------------

  /// Stores sensitive data securely.
  Future<void> setSecuredString(
    String key,
    String value,
  ) {
    return _secureStorage.write(
      key: key,
      value: value,
    );
  }

  /// Reads sensitive data.
  ///
  /// Returns an empty string by default when the key is absent.
  Future<String> getSecuredString(
    String key, {
    String defaultValue = '',
  }) async {
    return await _secureStorage.read(key: key) ?? defaultValue;
  }

  /// Removes one secured value.
  Future<void> removeSecuredData(String key) {
    return _secureStorage.delete(key: key);
  }

  /// Deletes all keys stored by this secure-storage instance.
  ///
  /// Use carefully: this is not limited to authentication tokens.
  Future<void> clearAllSecuredData() {
    return _secureStorage.deleteAll();
  }
}
