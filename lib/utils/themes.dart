import 'package:flutter/material.dart';
import 'app_colors.dart';

class Themes {
  static ThemeData get light => ThemeData(
    appBarTheme: const AppBarTheme(centerTitle: true),
    useMaterial3: true,
    colorScheme: const ColorScheme(
      brightness: Brightness.light,

      primary: AppColors.lightPrimary,
      onPrimary: AppColors.lightOnPrimary,

      secondary: AppColors.secondary,
      onSecondary: AppColors.onSecondary,

      error: AppColors.error,
      onError: AppColors.onError,

      surface: AppColors.lightSurface,
      onSurface: AppColors.lightOnSurface,
    ),
  );

  static ThemeData get dark => ThemeData(
    appBarTheme: const AppBarTheme(centerTitle: true),
    useMaterial3: true,
    colorScheme: const ColorScheme(
      brightness: Brightness.dark,

      primary: AppColors.darkPrimary,
      onPrimary: AppColors.darkOnPrimary,

      secondary: AppColors.secondary,
      onSecondary: AppColors.onSecondary,

      error: AppColors.error,
      onError: AppColors.onError,

      surface: AppColors.darkSurface,
      onSurface: AppColors.darkOnSurface,
    ),
  );
}
