import 'package:flutter/material.dart';
import 'package:spender/features/theme/domain/usecases/get_theme.dart';
import 'package:spender/features/theme/domain/usecases/save_theme.dart';
import 'package:spender/features/theme/presentation/enums/app_theme_enum.dart';
import 'package:spender/features/theme/presentation/theme/theme_colors.dart';
import 'package:spender/util/di/di.dart';

class ThemeProvider extends ChangeNotifier {
  AppThemeEnum _themeMode = AppThemeEnum.dark;

  ThemeColors get colors => ThemeColors.fromMode(_themeMode);
  AppThemeEnum get mode => _themeMode;

  ThemeProvider() {
    _loadTheme();
  }

  void toggleTheme() {
    _themeMode = _themeMode == AppThemeEnum.light
        ? AppThemeEnum.dark
        : AppThemeEnum.light;
    _saveTheme();
    notifyListeners();
  }

  Future<void> _saveTheme() async {
    final saveThemeUsecase = sl<SaveThemeUsecase>();
    await saveThemeUsecase(SaveThemeUsecaseInput(themeName: _themeMode.name));
  }

  Future<void> _loadTheme() async {
    final getThemeusecase = sl<GetThemeUsecase>();
    final output = await getThemeusecase(GetThemeUsecaseInput());
    _themeMode = AppThemeEnum.values.firstWhere(
        (e) => e.name == output.themeName,
        orElse: () => AppThemeEnum.dark);
    notifyListeners();
  }
}
