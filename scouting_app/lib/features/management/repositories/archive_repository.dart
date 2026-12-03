// Package imports:
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Project imports:
import 'package:scouting_app/features/management/models/anno_associativo.dart';

/// Provider for the archive repository.
final archiveRepositoryProvider =
    Provider<ArchiveRepository>((ref) => ArchiveRepository());

/// Repository for managing archival operations.
class ArchiveRepository {
  /// Retrieves all anni associativi (fiscal years).
  Future<List<AnnoAssociativo>> fetchAllAnni() async {
    // Return empty list as placeholder
    return [];
  }
}
