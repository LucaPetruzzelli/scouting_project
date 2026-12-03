// lib/core/widgets/custom_text_field.dart
// Package imports:
import 'package:flutter/material.dart';

/// A customizable text field widget with validation support.
///
/// [label] - The label text to display above the field.
/// [initialValue] - Optional initial value for the text field.
/// [onChanged] - Callback when the text changes.
/// [validator] - Optional validation function returning an error message.
/// [isRequired] - If true, adds a 'required' validation check.
class CustomTextField extends StatelessWidget {
  /// Creates a [CustomTextField] widget.
  const CustomTextField({
    required this.label,
    this.onChanged,
    this.validator,
    this.initialValue,
    this.isRequired = false,
    super.key,
  });

  /// The label text to display above the field.
  final String label;

  /// Optional initial value for the text field.
  final String? initialValue;

  /// Callback when the text changes.
  final ValueChanged<String>? onChanged;

  /// Optional validation function returning an error message.
  final String? Function(String?)? validator;

  /// If true, adds a 'required' validation check.
  final bool isRequired;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      initialValue: initialValue,
      onChanged: onChanged,
      validator: validator ??
          (isRequired
              ? (v) => (v?.isEmpty ?? true) ? '$label is required' : null
              : null),
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
      ),
    );
  }
}
