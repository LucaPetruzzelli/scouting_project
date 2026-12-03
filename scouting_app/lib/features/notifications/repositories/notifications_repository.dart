// lib/features/notifications/repositories/notifications_repository.dart

import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:scouting_app/core/services/logging_service.dart';
import 'package:scouting_app/features/notifications/models/notification_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Provider for [NotificationsRepository] instance.
final notificationsRepositoryProvider =
    Provider<NotificationsRepository>((ref) {
  return NotificationsRepository(Supabase.instance.client);
});

/// Repository for managing user notifications.
///
/// Handles fetching, streaming, marking as read, and deletion
/// of notifications via Supabase.
class NotificationsRepository {
  /// Creates a [NotificationsRepository] with the given [SupabaseClient].
  NotificationsRepository(this._supabase);
  final SupabaseClient _supabase;

  /// Fetches all notifications for the specified [userId].
  Future<List<NotificationModel>> fetchUserNotifications(String userId) async {
    try {
      final response = await _supabase
          .from('notifications')
          .select()
          .eq('user_id', userId)
          .order('created_at', ascending: false);

      return response.map(NotificationModel.fromJson).toList();
    } on Object catch (e, st) {
      if (kDebugMode) {
        LoggingService.error('Errore recupero notifiche: $e', st);
      }
      throw Exception('Impossibile caricare le notifiche');
    }
  }

  /// Streams notifications for the specified [userId] in real-time.
  Stream<List<NotificationModel>> streamUserNotifications(String userId) {
    return _supabase
        .from('notifications')
        .stream(primaryKey: ['id'])
        .eq('user_id', userId)
        .order('created_at')
        .map((data) => data.map(NotificationModel.fromJson).toList());
  }

  /// Marks a notification as read.
  Future<void> markAsRead(String id) async {
    try {
      await _supabase
          .from('notifications')
          .update({'is_read': true}).eq('id', id);
    } on Object catch (e, st) {
      if (kDebugMode) {
        LoggingService.error('Errore aggiornamento notifica: $e', st);
      }
      throw Exception('Impossibile aggiornare la notifica');
    }
  }

  /// Marks all notifications for a user as read.
  Future<void> markAllAsRead(String userId) async {
    try {
      await _supabase
          .from('notifications')
          .update({'is_read': true})
          .eq('user_id', userId)
          .eq('is_read', false);
    } on Object catch (e, st) {
      if (kDebugMode) {
        LoggingService.error('Errore aggiornamento notifiche: $e', st);
      }
      throw Exception('Impossibile aggiornare le notifiche');
    }
  }

  /// Deletes a notification with the specified [id].
  Future<void> deleteNotification(String id) async {
    try {
      await _supabase.from('notifications').delete().eq('id', id);
    } on Object catch (e, st) {
      if (kDebugMode) {
        LoggingService.error('Errore eliminazione notifica: $e', st);
      }
      throw Exception('Impossibile eliminare la notifica');
    }
  }
}
