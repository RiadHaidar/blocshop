import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefHelper {
  // Private constructor
  SharedPrefHelper._();

  static SharedPreferences? _preferences;

  // Initialize SharedPreferences
  static Future<void> init() async {
    _preferences = await SharedPreferences.getInstance();
  }

  // Save data
  static Future<bool> setData(String key, dynamic value) async {
    if (_preferences == null) await init();

    if (value is String) {
      return await _preferences!.setString(key, value);
    } else if (value is int) {
      return await _preferences!.setInt(key, value);
    } else if (value is bool) {
      return await _preferences!.setBool(key, value);
    } else if (value is double) {
      return await _preferences!.setDouble(key, value);
    } else if (value is List<String>) {
      return await _preferences!.setStringList(key, value);
    }
    return false;
  }

  // Get String
  static String? getString(String key) {
    return _preferences?.getString(key);
  }

  // Get Int
  static int? getInt(String key) {
    return _preferences?.getInt(key);
  }

  // Get Bool
  static bool getBool(String key) {
    return _preferences?.getBool(key) ?? false;
  }

  // Get Double
  static double? getDouble(String key) {
    return _preferences?.getDouble(key);
  }

  // Get String List
  static List<String>? getStringList(String key) {
    return _preferences?.getStringList(key);
  }

  // Remove data
  static Future<bool> removeData(String key) async {
    if (_preferences == null) await init();
    return await _preferences!.remove(key);
  }

  // Clear all data
  static Future<bool> clearAll() async {
    if (_preferences == null) await init();
    return await _preferences!.clear();
  }

  // Check if key exists
  static bool containsKey(String key) {
    return _preferences?.containsKey(key) ?? false;
  }
}
