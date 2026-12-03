// Package imports:
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'theme_provider.freezed.dart';
part 'theme_provider.g.dart';

/// State class for theme management.
@freezed
class ThemeState with _$ThemeState {
  /// Creates a theme state with the specified [mode].
  const factory ThemeState({
    @Default(ThemeMode.system) ThemeMode mode,
  }) = _ThemeState;

  /// Creates a [ThemeState] from JSON map.
  factory ThemeState.fromJson(Map<String, dynamic> json) =>
      _$ThemeStateFromJson(json);
}

/// Provider for theme state management.
final themeProvider = StateNotifierProvider<ThemeNotifier, ThemeState>((ref) {
  return ThemeNotifier();
});

/// Notifier class for managing theme preferences.
class ThemeNotifier extends StateNotifier<ThemeState> {
  /// Creates a [ThemeNotifier] with initial system theme mode.
  ThemeNotifier() : super(const ThemeState());

  /// Updates the theme mode to the specified [mode].
  void setTheme(ThemeMode mode) {
    state = ThemeState(mode: mode);
  }
}
