// Package imports:
import 'package:flutter/material.dart';

/// Dashboard widget for the Soci (member) view.
class SociDashboard extends StatelessWidget {
  /// Creates a [SociDashboard] widget.
  const SociDashboard({
    required this.filter,
    super.key,
  });

  /// The filter to apply to the dashboard.
  final String filter;

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text('SociDashboard'),
    );
  }
}
