import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:scouting_app/core/services/logging_service.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Provider for [CampettiRepository] instance.
final campettiRepositoryProvider = Provider<CampettiRepository>((ref) {
  return CampettiRepository(Supabase.instance.client);
});

/// Repository for managing campetti (credits) data.
class CampettiRepository {
  /// Creates a [CampettiRepository] with the given [SupabaseClient].
  CampettiRepository(this._supabase);

  /// The Supabase client for database operations.
  final SupabaseClient _supabase;

  /// Retrieves campetti for a specific profile.
  Future<List<Map<String, dynamic>>> getCampettiByProfile(
      String profileId) async {
    try {
      final response = await _supabase
          .from('campetti')
          .select()
          .eq('profile_id', profileId)
          .order('data_inizio', ascending: false);
      return List<Map<String, dynamic>>.from(response);
    } on Object catch (e, st) {
      if (kDebugMode) {
        LoggingService.error('Errore recupero campetti: $e', st);
      }
      return [];
    }
  }

  /// Inserts a new campetto.
  Future<bool> insertCampetto(Map<String, dynamic> data) async {
    try {
      await _supabase.from('campetti').insert(data);
      return true;
    } on Object catch (e, st) {
      if (kDebugMode) {
        LoggingService.error('Errore inserimento campetto: $e', st);
      }
      return false;
    }
  }

  /// Deletes a campetto (if permitted by RLS policies).
  Future<bool> deleteCampetto(String id) async {
    try {
      await _supabase.from('campetti').delete().eq('id', id);
      return true;
    } on Object catch (e, st) {
      if (kDebugMode) {
        LoggingService.error('Errore eliminazione campetto: $e', st);
      }
      return false;
    }
  }

  /// Retrieves all pending campetti awaiting validation (for leaders).
  Future<List<Map<String, dynamic>>> getPendingCampetti() async {
    try {
      // Dobbiamo specificare la Foreign Key (!profile_id) perché campetti ha due FK verso profiles
      final response = await _supabase
          .from('campetti')
          .select('*, profiles!profile_id(nome, cognome, role, branch)')
          .eq('status', 'pending')
          .order('created_at', ascending: false);
      return List<Map<String, dynamic>>.from(response);
    } on Object catch (e, st) {
      if (kDebugMode) {
        LoggingService.error('Errore recupero campetti in attesa: $e', st);
      }
      return [];
    }
  }

  /// Validates or rejects a campetto.
  Future<bool> updateCampettoStatus(String id, String status) async {
    try {
      final uid = _supabase.auth.currentUser?.id;
      if (uid == null) {
        if (kDebugMode) {
          LoggingService.warning(
              'Utente non autenticato, non è possibile aggiornare lo status del campetto');
        }
        return false;
      }
      final myProfile =
          await _supabase.from('profiles').select().eq('id', uid).maybeSingle();
      if (kDebugMode) {
        LoggingService.debug('DEBUG IL MIO PROFILO: $myProfile');
      }

      final response = await _supabase
          .from('campetti')
          .update({
            'status': status,
            'validated_by': uid,
          })
          .eq('id', id)
          .select();

      if (kDebugMode) {
        LoggingService.debug('DEBUG UPDATE CAMPETTO: $response');
      }

      if (response.isEmpty) {
        if (kDebugMode) {
          LoggingService.warning(
              'Nessuna riga modificata. Probabilmente bloccato dalla policy RLS UPDATE.');
        }
        return false;
      }
      return true;
    } on Object catch (e, st) {
      if (kDebugMode) {
        LoggingService.error('Errore aggiornamento status campetto: $e', st);
      }
      return false;
    }
  }
}
