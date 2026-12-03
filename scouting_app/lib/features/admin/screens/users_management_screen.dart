// lib/features/admin/screens/users_management_screen.dart
// Package imports:
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Screen for managing all users in the system.
///
/// Displays a list of all users and provides filtering capabilities.
class UsersManagementScreen extends ConsumerStatefulWidget {
  /// Creates a [UsersManagementScreen] widget.
  const UsersManagementScreen({super.key});

  @override
  ConsumerState<UsersManagementScreen> createState() =>
      _UsersManagementScreenState();
}

class _UsersManagementScreenState extends ConsumerState<UsersManagementScreen> {
  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: Text('UsersManagementScreen')));
  }
}
