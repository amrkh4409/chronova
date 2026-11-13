import 'package:shared_preferences/shared_preferences.dart';

class LanguageService {
  static const _languageKey = 'app_language';
  static String _languageCode = 'en'; 

  static Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    _languageCode = prefs.getString(_languageKey) ?? 'en';
  }

  static String get languageCode => _languageCode;

  static Future<void> setLanguage(String code) async {
    _languageCode = code;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_languageKey, code);
  }
}
