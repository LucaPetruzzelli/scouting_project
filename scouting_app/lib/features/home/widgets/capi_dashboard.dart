// Package imports:
import 'package:flutter/material.dart';

/// Dashboard widget for the Capi (leader) view.
class CapiDashboard extends StatelessWidget {
  /// Creates a [CapiDashboard] widget.
  const CapiDashboard({
    required this.filter,
    super.key,
  });

  /// The filter to apply to the dashboard.
  final String filter;

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text('CapiDashboard'),
    );
  }
}
