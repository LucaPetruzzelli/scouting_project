// lib/features/admin/providers/admin_provider.dart
// Package imports:
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provider for admin-related data and functionality.
///
/// Manages user administration features including pending user approvals
/// and user filtering capabilities.
class AdminProvider {
  /// Creates a [AdminProvider] with the specified pending users and filter.
  const AdminProvider({
    required this.pendingUsers,
    required this.filter,
  });

  /// List of users pending approval.
  final List<Map<String, dynamic>> pendingUsers;

  /// Current filter settings for user management.
  final UsersFilter filter;

  /// Creates a copy with the given fields replaced with the new values.
  AdminProvider copyWith({
    List<Map<String, dynamic>>? pendingUsers,
    UsersFilter? filter,
  }) {
    return AdminProvider(
      pendingUsers: pendingUsers ?? this.pendingUsers,
      filter: filter ?? this.filter,
    );
  }
}

/// Filter settings for user management screens.
class UsersFilter {
  /// Creates a [UsersFilter] with the specified status and branch.
  const UsersFilter({this.status, this.branch});

  /// Filter by user status (e.g., 'pending', 'approved', 'rejected').
  final String? status;

  /// Filter by user branch (e.g., 'LC', 'EG', 'RS', 'Comunità Capi').
  final String? branch;

  /// Creates a copy with the given fields replaced with the new values.
  UsersFilter copyWith({String? status, String? branch}) {
    return UsersFilter(
      status: status ?? this.status,
      branch: branch ?? this.branch,
    );
  }
}

/// Provider for [AdminProvider] state.
final adminProvider = Provider<AdminProvider>((ref) {
  // TODO(2024): Implement admin provider
  return const AdminProvider(pendingUsers: [], filter: UsersFilter());
});
