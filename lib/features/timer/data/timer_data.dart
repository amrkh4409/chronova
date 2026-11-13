import 'dart:convert';
import 'package:chronova/features/timer/domain/model/timer_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TimerData {
  static const String _timerDataKey = "timer_data";

  /// ✅ حفظ بيانات العداد في SharedPreferences
  static Future<void> saveTimerData(TimerModel data) async {
    final prefs = await SharedPreferences.getInstance();
    try {
      final jsonString = jsonEncode(data.toJson());
      await prefs.setString(_timerDataKey, jsonString);
    } catch (e) {
      print("❌ Error saving timer data: $e");
    }
  }

  /// ✅ جلب بيانات العداد (لو موجودة)
  static Future<TimerModel?> getTimerData() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(_timerDataKey);

    if (jsonString == null) return null;

    try {
      final Map<String, dynamic> jsonMap = jsonDecode(jsonString);
      return TimerModel.fromJson(jsonMap);
    } catch (e) {
      print("❌ Error decoding timer data: $e");
      return null;
    }
  }

  /// ✅ حذف بيانات العداد (مثلاً عند إنهاء اليوم أو تسجيل الخروج)
  static Future<void> clearTimerData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_timerDataKey);
  }
}
