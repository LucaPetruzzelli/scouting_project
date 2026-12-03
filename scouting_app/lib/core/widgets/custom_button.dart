// lib/core/widgets/custom_button.dart
// Package imports:
import 'package:flutter/material.dart';

/// A customizable button widget with optional loading state.
///
/// [text] - The label text to display on the button.
/// [onPressed] - Callback when the button is pressed.
/// [loading] - If true, shows a circular progress indicator instead of text.
/// [backgroundColor] - Optional background color override.
/// [foregroundColor] - Optional foreground color (text/icon) override.
class CustomButton extends StatelessWidget {
  /// Creates a [CustomButton] widget.
  const CustomButton({
    required this.text,
    required this.onPressed,
    this.backgroundColor,
    this.foregroundColor,
    this.loading = false,
    super.key,
  });

  /// The label text to display on the button.
  final String text;

  /// Callback when the button is pressed.
  final VoidCallback onPressed;

  /// Optional background color override.
  final Color? backgroundColor;

  /// Optional foreground color (text/icon) override.
  final Color? foregroundColor;

  /// If true, shows a circular progress indicator instead of text.
  final bool loading;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor,
        foregroundColor: foregroundColor,
      ),
      child: loading
          ? const SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : Text(text),
    );
  }
}
