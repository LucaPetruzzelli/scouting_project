// Package imports:
import 'package:flutter/material.dart';

/// A header widget that displays a greeting message.
class GreetingHeader extends StatelessWidget {
  /// Creates a [GreetingHeader] widget.
  const GreetingHeader({
    required this.greeting,
    super.key,
  });

  /// The greeting message to display.
  final String greeting;

  @override
  Widget build(BuildContext context) {
    return Text(greeting);
  }
}
