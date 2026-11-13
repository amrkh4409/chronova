import 'package:chronova/core/services/language/language_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restart_app/restart_app.dart';

part 'language_state.dart';

class LanguageCubit extends Cubit<LanguageState> {
  LanguageCubit() : super(LanguageInitial());

  Future<void> loadLanguage() async {
    emit(LanguageChanged(LanguageService.languageCode));
  }

  void changeLanguage(String code) async {
    await LanguageService.setLanguage(code);
    emit(LanguageChanged(code));
  }
}
