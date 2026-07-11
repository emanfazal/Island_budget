import 'package:flutter/material.dart';
import 'package:spender/features/profile/domain/usecases/get_language.dart';
import 'package:spender/features/profile/domain/usecases/set_language.dart';
import 'package:spender/util/di/di.dart';

class LanguageProvider extends ChangeNotifier {
  Locale? locale;
  void changeLanguage(Locale value) {
    locale = value;
    setLanguageCode();
    notifyListeners();
  }

  Future<void> getLanguageCode() async {
    final getLanguageUsecase = sl<GetLanguageUsecase>();
    final output = await getLanguageUsecase(GetLanguageUsecaseInput());
    locale = Locale(output.languageCode);
    notifyListeners();
  }

  Future<void> setLanguageCode() async {
    final setSeenOnboardUsecase = sl<SetLanguageUsecase>();
    await setSeenOnboardUsecase(
        SetLanguageUsecaseInput(languageCode: locale?.languageCode ?? "ar"));
  }
}
