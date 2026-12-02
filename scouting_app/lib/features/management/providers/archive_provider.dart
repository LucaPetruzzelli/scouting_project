// lib/features/management/providers/archive_provider.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../repositories/archive_repository.dart';
import '../models/anno_associativo.dart';

/// Provider per la lista degli anni associativi con dati
final anniAssociativiProvider = FutureProvider<List<AnnoAssociativo>>((ref) async {
  final repository = ref.watch(archiveRepositoryProvider);
  return repository.getAnniAssociativiConDati();
});

/// Provider per i dettagli di un anno associativo specifico
final annoAssociativoDetailsProvider = FutureProvider.family<Map<String, dynamic>, int>((ref, annoInizio) async {
  final repository = ref.watch(archiveRepositoryProvider);
  return repository.getAnnoAssociativoDetails(annoInizio);
});

/// Provider per l'anno associativo corrente
final currentAnnoAssociativoProvider = Provider<int>((ref) {
  return DateTime.now().currentAnnoAssociativoInizio;
});

/// Provider per i dettagli completi di un singolo socio per un A.A. specifico
final socioArchiveDetailProvider = FutureProvider.family<Map<String, dynamic>?, ({int annoInizio, String profileId})>((ref, params) async {
  final repository = ref.watch(archiveRepositoryProvider);
  return repository.getSocioDetail(params.annoInizio, params.profileId);
});