// Dart imports:
import 'dart:io';

// Package imports:
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Project imports:
import 'package:scouting_app/features/profile/repositories/censimenti_repository.dart';

/// Provider for the authenticated user's censimento (documents).
final myCensimentoProvider = StateNotifierProvider<MyCensimentoNotifier,
    AsyncValue<List<Map<String, dynamic>>>>(
  (ref) {
    final repo = ref.watch(censimentiRepositoryProvider);
    return MyCensimentoNotifier(repo)
      ..loadCensimento(DateTime.now().year); // Usa l'anno corrente
  },
);

/// Notifier for managing the authenticated user's censimento (documents).
class MyCensimentoNotifier
    extends StateNotifier<AsyncValue<List<Map<String, dynamic>>>> {
  /// Creates a [MyCensimentoNotifier] with the provided repository.
  MyCensimentoNotifier(this._repo) : super(const AsyncValue.loading());

  /// The repository for censimento data.
  final CensimentiRepository _repo;

  /// The current year being viewed.
  int _currentAnno = DateTime.now().year;

  /// Loads censimento documents for the specified year.
  Future<void> loadCensimento(int anno) async {
    _currentAnno = anno;
    state = const AsyncValue.loading();
    try {
      final data = await _repo.getMyCensimentoDocuments(anno);
      state = AsyncValue.data(data);
    } on Object catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  /// Uploads a document of the specified type.
  Future<bool> uploadDocument(
      String documentType, File file, {String? existingDocId,}) async {
    final success = await _repo.uploadDocument(
        _currentAnno, documentType, file,
        existingDocId: existingDocId,
    );
    if (success) {
      await loadCensimento(_currentAnno); // Ricarica dopo l'upload
    }
    return success;
  }
}

/// Provider for pending censimenti awaiting validation (admin/leaders only).
final pendingCensimentiProvider = StateNotifierProvider<
    PendingCensimentiNotifier, AsyncValue<List<Map<String, dynamic>>>>(
  (ref) {
    final repo = ref.watch(censimentiRepositoryProvider);
    return PendingCensimentiNotifier(repo)..loadPending();
  },
);

/// Notifier for managing pending censimenti awaiting validation.
class PendingCensimentiNotifier
    extends StateNotifier<AsyncValue<List<Map<String, dynamic>>>> {
  /// Creates a [PendingCensimentiNotifier] with the provided repository.
  PendingCensimentiNotifier(this._repo) : super(const AsyncValue.loading());

  /// The repository for censimento data.
  final CensimentiRepository _repo;

  /// Loads pending censimenti documents awaiting validation.
  Future<void> loadPending() async {
    state = const AsyncValue.loading();
    try {
      final list = await _repo.getPendingCensimentoDocuments();
      state = AsyncValue.data(list);
    } on Object catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  /// Approves a censimento document by its ID.
  Future<bool> approve(String id) async {
    final success = await _repo.updateDocumentStatus(id, 'approved');
    if (success) {
      state =
          state.whenData((list) => list.where((c) => c['id'] != id).toList());
    }
    return success;
  }

  /// Rejects a censimento document by its ID.
  Future<bool> reject(String id) async {
    final success = await _repo.updateDocumentStatus(id, 'rejected');
    if (success) {
      state =
          state.whenData((list) => list.where((c) => c['id'] != id).toList());
    }
    return success;
  }
}
