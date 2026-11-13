import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:chronova/features/on_boarding/domain/models/on_boarding_data.dart';

class LocalStorageService {
  static const String _onBoardingKey = "onboarding_data";

  /// ✅ حفظ بيانات OnBoarding في SharedPreferences
  static Future<void> saveOnBoardingData(OnBoardingData data) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = jsonEncode(data.toJson());
    await prefs.setString(_onBoardingKey, jsonString);
    await prefs.setBool("complete_onboarding_data", true);
  }

  /// ✅ جلب البيانات المخزنة (لو موجودة)
  static Future<OnBoardingData?> getOnBoardingData() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(_onBoardingKey);
    if (jsonString == null) return null;

    final Map<String, dynamic> jsonMap = jsonDecode(jsonString);
    return OnBoardingData.fromJson(jsonMap);
  }

  static Future<bool> checkOnBoardingData() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool("complete_onboarding_data") ?? false;
  }

  /// ✅ حذف البيانات (مثلاً عند تسجيل الخروج)
  static Future<void> clearOnBoardingData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_onBoardingKey);
  }

  static Future<void> setThemeMode(ThemeMode mode) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setString('themeMode', mode.toString());
}

static Future<ThemeMode?> getThemeMode() async {
  final prefs = await SharedPreferences.getInstance();
  final themeString = prefs.getString('themeMode');
  if (themeString == null) return null;
  
  return ThemeMode.values.firstWhere(
    (mode) => mode.toString() == themeString,
    orElse: () => ThemeMode.system,
  );
}
}
