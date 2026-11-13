import 'package:shared_preferences/shared_preferences.dart';

class NotificationPref {
  static const _key = "notifications_enabled";

  static Future<void> setEnabled(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_key, value);
  }

  static Future<bool> isEnabled() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_key) ?? true; 
  }
}
