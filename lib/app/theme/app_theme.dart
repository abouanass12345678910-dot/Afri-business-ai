import 'package:flutter/material.dart';

import 'app_colors.dart';

/// Thèmes clair et sombre d'AFRI BUSINESS AI (Material 3).
class AppTheme {
  AppTheme._();

  static ThemeData get lightTheme {
    const colorScheme = ColorScheme(
      brightness: Brightness.light,
      primary: AppColors.emeraldPrimary,
      onPrimary: AppColors.pureWhite,
      primaryContainer: AppColors.emeraldSoftBg,
      onPrimaryContainer: AppColors.emeraldDark,
      secondary: AppColors.midnightNavy,
      onSecondary: AppColors.pureWhite,
      secondaryContainer: Color(0xFFE2E8F0),
      onSecondaryContainer: AppColors.midnightNavy,
      tertiary: AppColors.emeraldDark,
      onTertiary: AppColors.pureWhite,
      error: Color(0xFFB91C1C),
      onError: AppColors.pureWhite,
      surface: AppColors.lightSurface,
      onSurface: AppColors.midnightNavy,
      surfaceContainerHighest: AppColors.lightBackground,
      onSurfaceVariant: AppColors.grayTextSecondary,
      outline: AppColors.grayBorderLight,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.lightBackground,
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.midnightNavy,
        foregroundColor: AppColors.pureWhite,
        elevation: 0,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        color: AppColors.pureWhite,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: const BorderSide(color: AppColors.grayBorderLight),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: AppColors.pureWhite,
        indicatorColor: AppColors.emeraldSoftBg,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final isSelected = states.contains(WidgetState.selected);
          return TextStyle(
            fontSize: 12,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
            color: isSelected
                ? AppColors.emeraldPrimary
                : AppColors.grayTextSecondary,
          );
        }),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.emeraldPrimary,
          foregroundColor: AppColors.pureWhite,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
    );
  }

  static ThemeData get darkTheme {
    const colorScheme = ColorScheme(
      brightness: Brightness.dark,
      primary: AppColors.emeraldLight,
      onPrimary: AppColors.midnightNavy,
      primaryContainer: AppColors.emeraldDark,
      onPrimaryContainer: AppColors.pureWhite,
      secondary: Color(0xFF38BDF8),
      onSecondary: AppColors.midnightNavy,
      secondaryContainer: AppColors.midnightElevated,
      onSecondaryContainer: AppColors.pureWhite,
      tertiary: AppColors.emeraldLight,
      onTertiary: AppColors.midnightNavy,
      error: Color(0xFFF87171),
      onError: AppColors.midnightNavy,
      surface: AppColors.midnightSlate,
      onSurface: AppColors.pureWhite,
      surfaceContainerHighest: AppColors.midnightElevated,
      onSurfaceVariant: AppColors.grayTextMutedDark,
      outline: AppColors.grayBorderDark,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.midnightNavy,
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.midnightSlate,
        foregroundColor: AppColors.pureWhite,
        elevation: 0,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        color: AppColors.midnightSlate,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: const BorderSide(color: AppColors.grayBorderDark),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: AppColors.midnightSlate,
        indicatorColor: AppColors.midnightElevated,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final isSelected = states.contains(WidgetState.selected);
          return TextStyle(
            fontSize: 12,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
            color: isSelected
                ? AppColors.emeraldLight
                : AppColors.grayTextMutedDark,
          );
        }),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.emeraldLight,
          foregroundColor: AppColors.midnightNavy,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
    );
  }
}
