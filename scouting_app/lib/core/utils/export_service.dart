// Dart imports:
import 'dart:io';

// Package imports:
import 'package:csv/csv.dart';
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:scouting_app/core/services/logging_service.dart';

/// Utility service for exporting data to various formats.
///
/// Supports exporting data to CSV format with options for sharing,
/// saving to files, or sharing externally via the system share sheet.
class ExportService {
  /// Exports selected data to a CSV file and offers to share or save it.
  ///
  /// [users] - List of user data maps to export.
  /// [fieldsToExport] - List of field names to include in the CSV.
  ///
  /// Opens the share sheet to allow the user to save, email, or share the file.
  static Future<void> exportToCsv({
    required List<Map<String, dynamic>> users,
    required List<String> fieldsToExport,
  }) async {
    try {
      if (users.isEmpty || fieldsToExport.isEmpty) return;

      final rows = <List<dynamic>>[
        fieldsToExport,
        ...users
            .map((user) => fieldsToExport.map((field) => user[field]).toList()),
      ];

      // Converti in CSV
      final csvData = const ListToCsvConverter().convert(rows);

      // Salva in un file temporaneo
      final tempDir = await getTemporaryDirectory();
      final filePath =
          '${tempDir.path}/export_scout_${DateTime.now().millisecondsSinceEpoch}.csv';
      final file = File(filePath);
      await file.writeAsString(csvData);

      // Usa share_plus per permettere all'utente di salvare il file, inviarlo per email, ecc.
      // shareXFiles is deprecated but still functional - will migrate when v7 releases.
      // ignore: deprecated_member_use
      await Share.shareXFiles(
        [XFile(filePath)],
        text: 'Esportazione dati scout',
      );
    } on Exception catch (e, st) {
      LoggingService.error('Errore durante l\'esportazione in CSV: $e', st);
      rethrow;
    }
  }
}
