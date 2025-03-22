import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferencesHelper {
  final SharedPreferences _prefs;

  SharedPreferencesHelper(this._prefs);

  // Save token
  Future<void> saveToken(String token) async {
    await _prefs.setString("auth_token", token);
  }

  // Get token
  String? getToken() {
    return _prefs.getString("auth_token");
  }

  // Remove token
  Future<void> removeToken() async {
    await _prefs.remove("auth_token");
  }

  // Generic method to store a value
  Future<void> setValue(String key, String value) async {
    await _prefs.setString(key, value);
  }

  // Generic method to retrieve a value
  String? getValue(String key) {
    return _prefs.getString(key);
  }

  // Clear all stored data
  Future<void> clearAll() async {
    await _prefs.clear();
  }
}
