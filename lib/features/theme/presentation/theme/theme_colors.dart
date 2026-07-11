import 'package:flutter/material.dart';
import 'package:spender/features/theme/presentation/enums/app_theme_enum.dart';

class ThemeColors {
  final Color primary;
  final Color secondary;
  final Color tertiary;
  final Color alternate;
  final Color primaryText;
  final Color secondaryText;
  final Color primaryBackground;
  final Color secondaryBackground;
  final Color accent1;
  final Color accent2;
  final Color accent3;
  final Color accent4;
  final Color success;
  final Color warning;
  final Color error;
  final Color info;

  final Color lineColor;
  final Color seconderyLite;
  final Color purple;
  final Color purple2;
  final Color primary1;
  final Color transparent;
  final Color orange;
  final Color opacity;
  final Color opacity2;
  final Color opacity3;

  const ThemeColors({
    required this.primary,
    required this.secondary,
    required this.tertiary,
    required this.alternate,
    required this.primaryText,
    required this.secondaryText,
    required this.primaryBackground,
    required this.secondaryBackground,
    required this.accent1,
    required this.accent2,
    required this.accent3,
    required this.accent4,
    required this.success,
    required this.warning,
    required this.error,
    required this.info,
    required this.lineColor,
    required this.seconderyLite,
    required this.purple,
    required this.purple2,
    required this.primary1,
    required this.transparent,
    required this.orange,
    required this.opacity,
    required this.opacity2,
    required this.opacity3, required Color primarys,
  });

  // 🌞 Light Theme Colors
  static const light = ThemeColors(
    primary: Color(0xFF1414C2),
    secondary: Color(0xFFB0DE09),
    tertiary: Color(0xFFEE8B60),
    alternate: Color(0xFFEAEDF0),
    primaryText: Color(0xFF14181B),
    secondaryText: Color(0xFF9AA1AC),
    primaryBackground: Color(0xFFF0F3FA),
    secondaryBackground: Color(0xFFFFFFFF),
    accent1: Color(0x4C4B39EF),
    accent2: Color(0x4D39D2C0),
    accent3: Color(0x4DEE8B60),
    accent4: Color(0xCCFFFFFF),
    success: Color(0xFF1FB440),
    warning: Color(0xFFF9C158),
    error: Color(0xFFFF5963),
    info: Color(0xFFFFFFFF),
    lineColor: Color(0xFFF1F2F3),
    seconderyLite: Color(0xFFF5F8FE),
    purple: Color(0xFF742EF6),
    purple2: Color(0xFF8F3BF2),
    primary1: Color(0xFF1A93FF),
    transparent: Color(0xB3FFFFFF),
    orange: Color(0xFFFF7C00),
    opacity: Color(0x1A000000),
    opacity2: Color(0x9AFFFFFF),
    opacity3: Color(0x4E000000),
    primarys:  Color(0xFF89B509),
  );

  // 🌙 Dark Theme Colors
  static const dark = ThemeColors(
    primary: Color(0xFFB0DE09),
    primarys: Color(0xFF89B509),
    secondary: Color.fromARGB(255, 3, 87, 129),
    tertiary: Color(0xFFEE8B60),
    alternate: Color(0xFF313A49),
    primaryText: Color(0xFFFFFFFF),
    secondaryText: Color(0xFF95A1AC),
    primaryBackground: Color(0xFF101214),
    secondaryBackground: Color(0xFF202427),
    accent1: Color(0x4C4B39EF),
    accent2: Color(0x4D39D2C0),
    accent3: Color(0x4DEE8B60),
    accent4: Color(0xB2262D34),
    success: Color(0xFF1FB440),
    warning: Color(0xFFF9C158),
    error: Color(0xFFFF5963),
    info: Color(0xFFFFFFFF),
    lineColor: Color(0xFF1F2530),
    seconderyLite: Color(0xFF2A2F33),
    purple: Color(0xFF7D25F3),
    purple2: Color(0xFF8F3BF2),
    primary1: Color(0xFF1A93FF),
    transparent: Color(0xCB202427),
    orange: Color(0xFFFF7C00),
    opacity: Color(0x1AFFFFFF),
    opacity2: Color(0xB2474C4F),
    opacity3: Color(0x80000000),
  );

  static ThemeColors fromMode(AppThemeEnum mode) {
    return mode == AppThemeEnum.dark ? dark : light;
  }
}
