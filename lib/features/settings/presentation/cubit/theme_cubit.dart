import 'package:chronova/core/services/v1/local_storage_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'theme_state.dart';

class ThemeCubit extends Cubit<ThemeState> {
  ThemeCubit() : super(ThemeState(ThemeMode.system));

  Future<void> loadTheme() async {
    final savedTheme = await LocalStorageService.getThemeMode();
    emit(ThemeState(savedTheme ?? ThemeMode.system));
  }

  Future<void> changeTheme(ThemeMode mode) async {
    await LocalStorageService.setThemeMode(mode);
    emit(ThemeState(mode));
  }
}