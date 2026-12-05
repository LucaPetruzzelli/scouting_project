// lib/features/notices/repositories/notice_repository.dart

// Package imports:
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:scouting_app/core/services/logging_service.dart';
import 'package:scouting_app/features/notices/models/notice_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Provider for the notice repository.
final noticeRepositoryProvider = Provider<NoticeRepository>(
  (ref) => NoticeRepository(Supabase.instance.client),
);

/// Repository for managing notices/announcements.
class NoticeRepository {
  /// Creates a [NoticeRepository] with the given [SupabaseClient].
  NoticeRepository(this._supabase);

  final SupabaseClient _supabase;

  /// Retrieves all active notices.
  Future<List<Notice>> getAllNotices() async {
    try {
      final response = await _supabase
          .from('notices')
          .select()
          .eq('is_active', true)
          .order('created_at', ascending: false);
      return (response as List)
          .map((e) => Notice.fromJson(e as Map<String, dynamic>))
          .toList();
    } on Object catch (e, st) {
      LoggingService.error('Errore recupero avvisi: $e', st);
      return [];
    }
  }

  /// Gets notices by branch.
  Future<List<Notice>> getNoticesByBranch(String branch) async {
    try {
      final response = await _supabase
          .from('notices')
          .select()
          .eq('branch', branch)
          .eq('is_active', true)
          .order('created_at', ascending: false);
      return (response as List)
          .map((e) => Notice.fromJson(e as Map<String, dynamic>))
          .toList();
    } on Object catch (e, st) {
      LoggingService.error('Errore recupero avvisi per branca: $e', st);
      return [];
    }
  }

  /// Gets notices visible to all branches (public).
  Future<List<Notice>> getPublicNotices() async {
    try {
      final response = await _supabase
          .from('notices')
          .select()
          .eq('is_active', true)
          .eq('is_public', true)
          .order('created_at', ascending: false);
      return (response as List)
          .map((e) => Notice.fromJson(e as Map<String, dynamic>))
          .toList();
    } on Object catch (e, st) {
      LoggingService.error('Errore recupero avvisi pubblici: $e', st);
      return [];
    }
  }

  /// Creates a new notice.
  Future<String?> createNotice({
    required String title,
    required String content,
    required String authorId,
    required String authorName,
    required String branch,
    bool isPublic = false,
    NoticeType? type,
  }) async {
    try {
      final data = {
        'title': title,
        'content': content,
        'author_id': authorId,
        'author_name': authorName,
        'branch': branch,
        'is_active': true,
        'is_public': isPublic,
        'type': type?.name,
      };
      final response = await _supabase.from('notices').insert(data).select();
      if (response.isNotEmpty) {
        return response.first['id'] as String?;
      }
      return null;
    } on Object catch (e, st) {
      LoggingService.error('Errore creazione avviso: $e', st);
      return null;
    }
  }

  /// Updates an existing notice.
  Future<bool> updateNotice(String id, Map<String, dynamic> data) async {
    try {
      final response =
          await _supabase.from('notices').update(data).eq('id', id).select();
      return response.isNotEmpty;
    } on Object catch (e, st) {
      LoggingService.error('Errore aggiornamento avviso: $e', st);
      return false;
    }
  }

  /// Deletes a notice (soft delete by setting is_active to false).
  Future<bool> deleteNotice(String id) async {
    try {
      final response = await _supabase
          .from('notices')
          .update({'is_active': false})
          .eq('id', id)
          .select();
      return response.isNotEmpty;
    } on Object catch (e, st) {
      LoggingService.error('Errore eliminazione avviso: $e', st);
      return false;
    }
  }

  /// Searches notices by title or content.
  Future<List<Notice>> searchNotices(String query) async {
    try {
      final response = await _supabase
          .from('notices')
          .select()
          .or('title.ilike.%$query%,content.ilike.%$query%')
          .eq('is_active', true)
          .order('created_at', ascending: false);
      return (response as List)
          .map((e) => Notice.fromJson(e as Map<String, dynamic>))
          .toList();
    } on Object catch (e, st) {
      LoggingService.error('Errore ricerca avvisi: $e', st);
      return [];
    }
  }
}
