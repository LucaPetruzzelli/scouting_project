// Package imports:
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Data class for target selection options.
class TargetSelection {
  /// Creates a [TargetSelection] with the specified options.
  const TargetSelection({
    this.roles = const [],
    this.branches = const [],
    this.squads = const [],
    this.users = const [],
  });

  /// List of selected roles.
  final List<String> roles;

  /// List of selected branches.
  final List<String> branches;

  /// List of selected squads.
  final List<String> squads;

  /// List of selected users.
  final List<String> users;

  /// Creates a copy with the specified values replaced.
  TargetSelection copyWith({
    List<String>? roles,
    List<String>? branches,
    List<String>? squads,
    List<String>? users,
  }) {
    return TargetSelection(
      roles: roles ?? this.roles,
      branches: branches ?? this.branches,
      squads: squads ?? this.squads,
      users: users ?? this.users,
    );
  }
}

/// Arguments for the multi-select target dialog.
class MultiSelectTargetDialogArgs {
  /// Creates a [MultiSelectTargetDialogArgs] with the specified parameters.
  const MultiSelectTargetDialogArgs({
    required this.title,
    required this.initialValues,
    required this.options,
  });

  /// The title of the dialog.
  final String title;

  /// The initial values for selection.
  final List<String> initialValues;

  /// The available options to select from.
  final List<String> options;
}

/// Dialog widget for multi-selecting targets (roles, branches, squads, users).
class MultiSelectTargetDialog extends ConsumerStatefulWidget {
  /// Creates a [MultiSelectTargetDialog] widget.
  const MultiSelectTargetDialog({
    required this.initialSelection,
    required this.userRole,
    required this.userBranch,
    required this.userSquad,
    required this.canCreateGroupEvents,
    super.key,
  });

  /// The initial selection state.
  final TargetSelection initialSelection;

  /// The user's role.
  final String userRole;

  /// The user's branch.
  final String userBranch;

  /// The user's squad.
  final String userSquad;

  /// Whether the user can create group events.
  final bool canCreateGroupEvents;

  @override
  ConsumerState<MultiSelectTargetDialog> createState() =>
      _MultiSelectTargetDialogState();
}

class _MultiSelectTargetDialogState
    extends ConsumerState<MultiSelectTargetDialog> {
  late TargetSelection _selection;

  @override
  void initState() {
    super.initState();
    _selection = widget.initialSelection;
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Select Targets'),
      content: SizedBox(
        width: double.maxFinite,
        height: 300,
        child: Column(
          children: [
            // Roles section
            _buildMultiSelectSection(
              'Roles',
              const ['Leadership', 'Medical', 'Logistics'],
              _selection.roles,
              (List<String> selected) {
                setState(() {
                  _selection = _selection.copyWith(roles: selected);
                });
              },
            ),
            // Branches section
            _buildMultiSelectSection(
              'Branches',
              const ['Infantry', 'Cavalry', 'Artillery'],
              _selection.branches,
              (List<String> selected) {
                setState(() {
                  _selection = _selection.copyWith(branches: selected);
                });
              },
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(_selection),
          child: const Text('OK'),
        ),
      ],
    );
  }

  Widget _buildMultiSelectSection(
    String title,
    List<String> options,
    List<String> selected,
    void Function(List<String> selected) onSelect,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: Theme.of(context).textTheme.titleMedium),
        Wrap(
          spacing: 8,
          children: options.map((option) {
            return FilterChip(
              selected: selected.contains(option),
              label: Text(option),
              onSelected: (isSelected) {
                final newSelected = List<String>.from(selected);
                if (isSelected) {
                  newSelected.add(option);
                } else {
                  newSelected.remove(option);
                }
                onSelect(newSelected);
              },
            );
          }).toList(),
        ),
      ],
    );
  }
}
