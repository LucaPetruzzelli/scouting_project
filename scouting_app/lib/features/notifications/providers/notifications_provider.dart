// Dart imports:
import 'dart:async';

// Package imports:
import 'package:flutter/foundation.dart' show visibleForTesting;
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Project imports:
import 'package:scouting_app/features/auth/providers/auth_provider.dart';
import 'package:scouting_app/features/notifications/models/notification_model.dart';
import 'package:scouting_app/features/notifications/repositories/notifications_repository.dart';

/// Provider for notifications state.
final notificationsProvider = StateNotifierProvider<NotificationsNotifier,
    AsyncValue<List<NotificationModel>>>(
  (ref) {
    final repository = ref.watch(notificationsRepositoryProvider);
    final authState = ref.watch(authProvider);
    final userId = authState.user?.id;

    return NotificationsNotifier(repository, userId);
  },
);

/// State notifier for managing user notifications.
///
/// Handles loading, marking as read, and deletion of notifications
/// with local optimistic updates and stream synchronization.
class NotificationsNotifier
    extends StateNotifier<AsyncValue<List<NotificationModel>>> {
  /// Creates a [NotificationsNotifier] with the given repository and user.
  NotificationsNotifier(this._repository, this._userId)
      : super(const AsyncValue.loading()) {
    if (_userId != null) {
      loadNotifications(); // Initial load for speed
      _listenToStream();
    } else {
      state = const AsyncValue.data([]);
    }
  }
  final NotificationsRepository _repository;
  final String? _userId;
  StreamSubscription<List<NotificationModel>>? _subscription;

  List<NotificationModel> _latestStreamData = [];
  final Set<String> _pendingDeletes = {};
  final Map<String, Timer> _deleteTimers = {};

  void _listenToStream() {
    _subscription?.cancel();
    if (_userId != null) {
      _subscription = _repository.streamUserNotifications(_userId).listen(
        (notifications) {
          _latestStreamData = notifications;
          _updateStateFromStream();
        },
        onError: (Object err, StackTrace st) {
          state = AsyncValue.error(err, st);
        },
      );
    }
  }

  void _updateStateFromStream() {
    state = AsyncValue.data(
      _latestStreamData.where((n) => !_pendingDeletes.contains(n.id)).toList(),
    );
  }

  @override
  void dispose() {
    for (final timer in _deleteTimers.values) {
      timer.cancel();
    }
    _subscription?.cancel();
    super.dispose();
  }

  /// Loads notifications for the current user.
  Future<void> loadNotifications() async {
    if (_userId == null) return;

    state = const AsyncValue.loading();
    try {
      final notifications = await _repository.fetchUserNotifications(_userId);
      state = AsyncValue.data(notifications);
    } on Object catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  /// Marks a notification as read.
  Future<void> markAsRead(String id) async {
    if (state.value == null) return;

    // Optimistic UI update
    final currentList = state.value!;
    final updatedList = currentList.map((n) {
      if (n.id == id) {
        return n.copyWith(isRead: true);
      }
      return n;
    }).toList();

    state = AsyncValue.data(updatedList);

    try {
      await _repository.markAsRead(id);
    } on Object catch (_) {
      // Revert on error
      state = AsyncValue.data(currentList);
    }
  }

  /// Marks all notifications as read.
  Future<void> markAllAsRead() async {
    if (_userId == null || state.value == null) return;

    final currentList = state.value!;
    final updatedList =
        currentList.map((n) => n.copyWith(isRead: true)).toList();

    state = AsyncValue.data(updatedList);

    try {
      await _repository.markAllAsRead(_userId);
    } on Object catch (_) {
      state = AsyncValue.data(currentList);
    }
  }

  /// Queues a notification for deletion (with undo capability).
  ///
  /// The notification is removed from UI immediately but only
  /// deleted from database after 4 seconds.
  void deleteNotification(String id) {
    if (state.value == null) return;

    // Aggiungiamo ai pending delete e aggiorniamo la UI localmente
    _pendingDeletes.add(id);
    _updateStateFromStream();

    // Impostiamo un timer per l'effettiva eliminazione su DB dopo 4 secondi
    _deleteTimers[id]?.cancel();
    _deleteTimers[id] = Timer(const Duration(seconds: 4), () async {
      _pendingDeletes.remove(id);
      _deleteTimers.remove(id);
      try {
        await _repository.deleteNotification(id);
      } on Object catch (_) {
        // Se fallisce, ricarichiamo i dati dal DB (il backend ha l'ultima parola)
        unawaited(loadNotifications());
      }
    });
  }

  /// Helper to wrap unawaited futures.
  @visibleForTesting
  void unawaited(Future<void> future) {
    Future<void>.value(future);
  }

  /// Restores a pending-deleted notification (undo delete).
  void restoreNotification(String id) {
    if (_pendingDeletes.contains(id)) {
      // Annulliamo il timer e rimuoviamo dai pending delete
      _deleteTimers[id]?.cancel();
      _deleteTimers.remove(id);
      _pendingDeletes.remove(id);

      // Ripristiniamo la UI
      _updateStateFromStream();
    }
  }

  /// Returns the count of unread notifications.
  int get unreadCount {
    if (state.value == null) return 0;
    return state.value!.where((n) => !n.isRead).length;
  }
}
