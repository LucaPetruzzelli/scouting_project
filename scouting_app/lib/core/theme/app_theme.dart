// lib/core/theme/app_theme.dart

// Package imports:
import 'package:flutter/material.dart';

// Project imports:
import 'package:scouting_app/core/theme/app_colors.dart';

/// Utility class that defines the app's visual theme.
///
/// Provides light and dark theme variations using the
/// institutional AGESCI Bari 10 color scheme.
class AppTheme {
  /// Returns the light theme configuration.
  static ThemeData get lightTheme {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: AppColors.primaryRed,
      secondary: AppColors.secondaryBlue,
      surface: AppColors.lightSurface,
    );
    return _buildTheme(colorScheme, AppColors.lightBackground);
  }

  /// Returns the dark theme configuration.
  static ThemeData get darkTheme {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: AppColors.primaryRedDark,
      secondary: AppColors.secondaryBlueDark,
      surface: AppColors.darkSurface,
    );
    return _buildTheme(colorScheme, AppColors.darkBackground);
  }

  static ThemeData _buildTheme(ColorScheme colorScheme, Color background) {
    return ThemeData(
      colorScheme: colorScheme,
      scaffoldBackgroundColor: background,
      appBarTheme: AppBarTheme(
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
      ),
      textTheme: TextTheme(
        bodyLarge: TextStyle(color: colorScheme.onSurface),
        bodyMedium: TextStyle(color: colorScheme.onSurface),
        bodySmall: TextStyle(color: colorScheme.onSurfaceVariant),
      ),
    );
  }
}
