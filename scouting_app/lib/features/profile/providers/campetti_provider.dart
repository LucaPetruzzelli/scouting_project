// Package imports:
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Project imports:
import 'package:scouting_app/features/auth/providers/auth_provider.dart';
import 'package:scouting_app/features/profile/repositories/campetti_repository.dart';

/// Provider for the authenticated user's campetti (credits).
final myCampettiProvider = StateNotifierProvider<CampettiNotifier,
    AsyncValue<List<Map<String, dynamic>>>>((ref) {
  final authState = ref.watch(authProvider);
  final profileId = authState.profile?['id'] as String?;
  return CampettiNotifier(ref.read(campettiRepositoryProvider), profileId);
});

/// Notifier for managing the authenticated user's campetti (credits).
class CampettiNotifier
    extends StateNotifier<AsyncValue<List<Map<String, dynamic>>>> {
  /// Creates a [CampettiNotifier] with the provided repository and profile ID.
  CampettiNotifier(this._repository, this._profileId)
      : super(const AsyncValue.loading()) {
    if (_profileId != null) {
      loadCampetti();
    } else {
      state = const AsyncValue.data([]);
    }
  }

  /// The repository for campetti data.
  final CampettiRepository _repository;

  /// The profile ID of the authenticated user.
  final String? _profileId;

  /// Loads campetti for the current user.
  Future<void> loadCampetti() async {
    if (_profileId == null) return;
    state = const AsyncValue.loading();
    final data = await _repository.getCampettiByProfile(_profileId);
    state = AsyncValue.data(data);
  }

  /// Adds a new campetto (credit) with the specified details.
  Future<bool> addCampetto(
      String titolo, String tipo, DateTime start, DateTime end,
    ) async {
    if (_profileId == null) return false;
    final success = await _repository.insertCampetto({
      'profile_id': _profileId,
      'titolo': titolo,
      'tipo': tipo,
      'data_inizio': start.toIso8601String(),
      'data_fine': end.toIso8601String(),
    });
    if (success) {
      await loadCampetti(); // Ricarica la lista per prendere il nuovo ID e lo status 'pending'
    }
    return success;
  }

  /// Removes a campetto by its ID.
  Future<bool> removeCampetto(String id) async {
    final success = await _repository.deleteCampetto(id);
    if (success) {
      state =
          state.whenData((list) => list.where((c) => c['id'] != id).toList());
    }
    return success;
  }
}

/// Provider for pending campetti awaiting validation (admin/leaders only).
final pendingCampettiProvider = StateNotifierProvider<PendingCampettiNotifier,
    AsyncValue<List<Map<String, dynamic>>>>((ref) {
  return PendingCampettiNotifier(ref.read(campettiRepositoryProvider));
});

/// Notifier for managing pending campetti awaiting validation.
class PendingCampettiNotifier
    extends StateNotifier<AsyncValue<List<Map<String, dynamic>>>> {
  /// Creates a [PendingCampettiNotifier] with the provided repository.
  PendingCampettiNotifier(this._repository)
      : super(const AsyncValue.loading()) {
    loadPending();
  }

  /// The repository for campetti data.
  final CampettiRepository _repository;

  /// Loads pending campetti awaiting validation.
  Future<void> loadPending() async {
    state = const AsyncValue.loading();
    final data = await _repository.getPendingCampetti();
    state = AsyncValue.data(data);
  }

  /// Approves a campetto by its ID.
  Future<bool> approve(String id) async {
    final success = await _repository.updateCampettoStatus(id, 'approved');
    if (success) {
      state =
          state.whenData((list) => list.where((c) => c['id'] != id).toList());
    }
    return success;
  }

  /// Rejects a campetto by its ID.
  Future<bool> reject(String id) async {
    final success = await _repository.updateCampettoStatus(id, 'rejected');
    if (success) {
      state =
          state.whenData((list) => list.where((c) => c['id'] != id).toList());
    }
    return success;
  }
}
