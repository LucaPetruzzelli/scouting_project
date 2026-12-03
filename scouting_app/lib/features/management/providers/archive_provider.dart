// Package imports:
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Project imports:
import 'package:scouting_app/features/management/models/anno_associativo.dart';
import 'package:scouting_app/features/management/repositories/archive_repository.dart';

/// Provider for loading all anni associativi (fiscal years).
final anniAssociativiProvider = StateNotifierProvider<AnniAssociativiNotifier,
    AsyncValue<List<AnnoAssociativo>>>(
  AnniAssociativiNotifier.new,
);

/// Provider for getting the current anno associativo.
final currentAnnoAssociativoProvider = Provider<AnnoAssociativo>((ref) {
  final now = DateTime.now();
  final inizio = now.month >= 9 ? now.year : now.year - 1;
  return AnnoAssociativo(
    annoInizio: inizio,
    displayName: 'A.A. $inizio-${inizio + 1}',
    hasData: false,
    dataInizio: DateTime(inizio, 9),
    dataFine: DateTime(inizio + 1, 8, 31),
  );
});

/// Provider for anno associativo details (families pattern).
final annoAssociativoDetailsProvider =
    Provider.family<AsyncValue<Map<String, dynamic>>, int>((ref, annoInizio) {
  // Return placeholder data
  return const AsyncValue.data({
    'profili': <dynamic>[],
    'eventi': <dynamic>[],
    'pagamenti': <dynamic>[],
    'censimenti': <dynamic>[],
  });
});

/// State notifier for managing the list of anni associativi.
class AnniAssociativiNotifier
    extends StateNotifier<AsyncValue<List<AnnoAssociativo>>> {
  /// Creates an [AnniAssociativiNotifier] with the provided ref.
  AnniAssociativiNotifier(this.ref) : super(const AsyncValue.loading()) {
    _loadAnni();
  }

  /// The reference to the provider container, used to read other providers.
  final Ref ref;

  /// Loads anni associativi from the repository.
  Future<void> _loadAnni() async {
    try {
      final repository = ref.read(archiveRepositoryProvider);
      final anni = await repository.fetchAllAnni();
      state = AsyncValue.data(anni);
    } on Exception catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}
