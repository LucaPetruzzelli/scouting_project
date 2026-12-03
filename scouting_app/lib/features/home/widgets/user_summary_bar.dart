// Package imports:
import 'package:flutter/material.dart';

/// A bar widget that displays a summary of user information.
class UserSummaryBar extends StatelessWidget {
  /// Creates a [UserSummaryBar] widget.
  const UserSummaryBar({
    required this.summary,
    super.key,
  });

  /// The summary text to display.
  final String summary;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Text(summary),
    );
  }
}
