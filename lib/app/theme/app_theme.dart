import 'package:flutter/material.dart';

class AppColors {
  static const navy = Color(0xFF0F2444);
  static const blue = Color(0xFF2563EB);
  static const orange = Color(0xFFFF9800);
  static const orangeSoft = Color(0xFFFFF1DB);
  static const background = Color(0xFFF5F7FA);
  static const textPrimary = Color(0xFF172033);
  static const textSecondary = Color(0xFF64748B);
  static const green = Color(0xFF16A34A);
  static const red = Color(0xFFDC2626);
  static const border = Color(0xFFE2E8F0);
}

class AppTheme {
  static ThemeData light() {
    final scheme =
        ColorScheme.fromSeed(
          seedColor: AppColors.blue,
          brightness: Brightness.light,
        ).copyWith(
          primary: AppColors.blue,
          secondary: AppColors.orange,
          error: AppColors.red,
        );
    return _base(scheme, AppColors.background);
  }

  static ThemeData dark() {
    final scheme = ColorScheme.fromSeed(
      seedColor: AppColors.blue,
      brightness: Brightness.dark,
    ).copyWith(secondary: AppColors.orange, error: AppColors.red);
    return _base(scheme, const Color(0xFF0B1730));
  }

  static ThemeData _base(ColorScheme scheme, Color background) {
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: background,
      cardTheme: CardThemeData(
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: AppColors.border),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size.fromHeight(52),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
    );
  }
}
