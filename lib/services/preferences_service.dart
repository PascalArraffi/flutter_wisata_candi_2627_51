import 'package:shared_preferences/shared_preferences.dart';

/// Small wrapper for the local key-value storage used by the auth screens.
class PreferencesService {
  static Future<SharedPreferences> _preferences() {
    return SharedPreferences.getInstance();
  }

  static Future<void> saveStringData(String key, String value) async {
    final prefs = await _preferences();
    await prefs.setString(key, value);
  }

  static Future<String?> getStringData(String key) async {
    final prefs = await _preferences();
    return prefs.getString(key);
  }

  static Future<void> removeData(String key) async {
    final prefs = await _preferences();
    await prefs.remove(key);
  }

  static Future<void> saveBoolData(String key, bool value) async {
    final prefs = await _preferences();
    await prefs.setBool(key, value);
  }

  static Future<bool?> getBoolData(String key) async {
    final prefs = await _preferences();
    return prefs.getBool(key);
  }
}
