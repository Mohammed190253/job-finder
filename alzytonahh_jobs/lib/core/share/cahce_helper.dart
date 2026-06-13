
import 'package:shared_preferences/shared_preferences.dart';

class CacheHelper {
  static SharedPreferences? sharedPreferences;

  // Initialize SharedPreferences
  static init() async {
    sharedPreferences = await SharedPreferences.getInstance();
  }

  // Save data to SharedPreferences
  static Future<bool> saveData({
    required String key,
    required dynamic value,
  }) async {
    if (value is String) return sharedPreferences!.setString(key, value);
    if (value is int) return sharedPreferences!.setInt(key, value);
    if (value is bool) return sharedPreferences!.setBool(key, value);
    if (value is double) return sharedPreferences!.setDouble(key, value);

    return false; // Unsupported type
  }

  // Get data from SharedPreferences
  static dynamic getData({
    required String key,
  }) {
    return sharedPreferences?.get(key);
  }

  // Save a boolean value to SharedPreferences
  static Future<bool?> putBoolean({
    required String key,
    required bool value,
  }) async {
    return sharedPreferences?.setBool(key, value);
  }

  // Clear a specific key from SharedPreferences
  static Future<Object> clearData({
    required String key,
  }) async {
    return sharedPreferences?.remove(key) ?? false;
  }
}