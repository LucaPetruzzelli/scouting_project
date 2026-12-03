// Package imports:
import 'package:flutter/material.dart';

/// A card widget displaying scout information.
class ScoutCard extends StatelessWidget {
  /// Creates a [ScoutCard] widget.
  const ScoutCard({
    required this.name,
    required this.surname,
    required this.role,
    required this.branch,
    this.jungleName,
    super.key,
  });

  /// The scout's first name.
  final String name;

  /// The scout's last name.
  final String surname;

  /// The scout's role.
  final String role;

  /// The scout's branch.
  final String branch;

  /// The scout's jungle name (optional).
  final String? jungleName;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text('$name $surname'),
        subtitle: Text('$role - $branch'),
        trailing: jungleName != null ? Chip(label: Text(jungleName!)) : null,
      ),
    );
  }
}
