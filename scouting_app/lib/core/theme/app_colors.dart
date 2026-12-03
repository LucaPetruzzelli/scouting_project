// lib/core/theme/app_colors.dart

// Package imports:
import 'package:flutter/material.dart';

/// Utility class containing app-wide color definitions.
///
/// Colors are organized by:
/// - Institutional colors (AGESCI Bari 10)
/// - Branch-specific colors
/// - Semantic state colors
/// - Light/dark theme surface colors
class AppColors {
  // Colori istituzionali AGESCI Bari 10 (Rosso primario, Blu secondario)
  /// Primary institutional red color.
  static const Color primaryRed = Color(0xFFD32F2F);

  /// Darker shade of primary red for pressed states.
  static const Color primaryRedDark = Color(0xFFEF5350);

  /// Secondary institutional blue color.
  static const Color secondaryBlue = Color(0xFF1565C0);

  /// Lighter shade of secondary blue for hover states.
  static const Color secondaryBlueDark = Color(0xFF42A5F5);

  // Colori distintivi per le Branche
  /// Yellow color for Lupetti/Coccinelle branch (L/C).
  static const Color brancoYellow = Color(0xFFFBC02D);

  /// Green color for Esploratori/Guide branch (E/G).
  static const Color repartoGreen = Color(0xFF2E7D32);

  /// Red color for Rover/Scolte branch (R/S).
  static const Color clanRed = Color(0xFFC62828);

  /// Purple color for Comunità Capi.
  static const Color cocaPurple = Color(0xFF6A1B9A);

  // Stati semantici
  /// Color for success states and confirmation messages.
  static const Color success = Color(0xFF2E7D32);

  /// Color for warning states and attention-required messages.
  static const Color warning = Color(0xFFEF6C00);

  /// Color for error states and failure messages.
  static const Color error = Color(0xFFC62828);

  // Superfici Light & Dark
  /// Light theme background color.
  static const Color lightBackground = Color(0xFFF8F9FA);

  /// Light theme surface/card color.
  static const Color lightSurface = Colors.white;

  /// Dark theme background color.
  static const Color darkBackground = Color(0xFF0F141C);

  /// Dark theme surface/card color.
  static const Color darkSurface = Color(0xFF1A222D);
}
