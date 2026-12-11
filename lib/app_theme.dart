import 'package:flutter/material.dart';

class AppColors {
  static const bg = Color(0xFF0A1128);
  static const surface = Color(0xFF111A3A);
  static const surfaceHigh = Color(0xFF18234B);
  static const border = Color(0xFF26335F);
  static const accent = Color(0xFFF5B841);
  static const accentSoft = Color(0x26F5B841);
  static const text = Color(0xFFE8ECF8);
  static const muted = Color(0xFF9AA5C4);
}

ThemeData buildTheme() {
  final base = ThemeData.dark(useMaterial3: true);
  return base.copyWith(
    scaffoldBackgroundColor: AppColors.bg,
    colorScheme: const ColorScheme.dark(
      primary: AppColors.accent,
      onPrimary: AppColors.bg,
      surface: AppColors.surface,
    ),
    textTheme: base.textTheme.apply(
      bodyColor: AppColors.text,
      displayColor: AppColors.text,
    ),
  );
}
