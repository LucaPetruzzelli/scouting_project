// lib/features/management/models/anno_associativo.dart
/// Modello per rappresentare un Anno Associativo (A.A.)
/// L'anno associativo va da settembre ad agosto (es. set 2025 - ago 2026 = A.A. 2025-2026)
class AnnoAssociativo {
  final int annoInizio; // es. 2025 per A.A. 2025-2026
  final String displayName; // es. "A.A. 2025-2026"
  final bool hasData;
  final DateTime dataInizio;
  final DateTime dataFine;
  final int? totaleSoci;
  final int? totaleCapi;
  final int? totaleEventi;
  final int? totaleQuoteIncassate;

  const AnnoAssociativo({
    required this.annoInizio,
    required this.displayName,
    required this.hasData,
    required this.dataInizio,
    required this.dataFine,
    this.totaleSoci,
    this.totaleCapi,
    this.totaleEventi,
    this.totaleQuoteIncassate,
  });

  factory AnnoAssociativo.fromJson(Map<String, dynamic> json) {
    return AnnoAssociativo(
      annoInizio: json['annoInizio'] as int,
      displayName: json['displayName'] as String,
      hasData: json['hasData'] as bool,
      dataInizio: DateTime.parse(json['dataInizio'] as String),
      dataFine: DateTime.parse(json['dataFine'] as String),
      totaleSoci: json['totaleSoci'] as int?,
      totaleCapi: json['totaleCapi'] as int?,
      totaleEventi: json['totaleEventi'] as int?,
      totaleQuoteIncassate: json['totaleQuoteIncassate'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'annoInizio': annoInizio,
      'displayName': displayName,
      'hasData': hasData,
      'dataInizio': dataInizio.toIso8601String(),
      'dataFine': dataFine.toIso8601String(),
      'totaleSoci': totaleSoci,
      'totaleCapi': totaleCapi,
      'totaleEventi': totaleEventi,
      'totaleQuoteIncassate': totaleQuoteIncassate,
    };
  }

  @override
  String toString() {
    return 'AnnoAssociativo(annoInizio: $annoInizio, displayName: $displayName, hasData: $hasData)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is AnnoAssociativo && other.annoInizio == annoInizio;
  }

  @override
  int get hashCode => annoInizio.hashCode;
}

/// Extension per calcolare l'anno associativo corrente
/// L'anno associativo va da settembre ad agosto (es. set 2025 - ago 2026 = A.A. 2025-2026)
extension AnnoAssociativoUtils on DateTime {
  /// Restituisce l'anno di inizio dell'anno associativo corrente
  /// Es: se oggi è novembre 2025 -> 2025 (A.A. 2025-2026)
  ///     se oggi è maggio 2026 -> 2025 (A.A. 2025-2026)
  ///     se oggi è settembre 2026 -> 2026 (A.A. 2026-2027)
  int get currentAnnoAssociativoInizio {
    // Se siamo da settembre in poi, l'anno associativo inizia quest'anno
    // Se siamo prima di settembre, l'anno associativo è iniziato l'anno scorso
    return month >= 9 ? year : year - 1;
  }

  /// Restituisce la stringa di display per l'anno associativo corrente
  String get currentAnnoAssociativoDisplay {
    final inizio = currentAnnoAssociativoInizio;
    return 'A.A. $inizio-${inizio + 1}';
  }

  /// Restituisce la data di inizio dell'anno associativo (1 settembre)
  DateTime get annoAssociativoInizio {
    final annoInizio = currentAnnoAssociativoInizio;
    return DateTime(annoInizio, 9, 1);
  }

  /// Restituisce la data di fine dell'anno associativo (31 agosto)
  DateTime get annoAssociativoFine {
    final annoInizio = currentAnnoAssociativoInizio;
    return DateTime(annoInizio + 1, 8, 31, 23, 59, 59);
  }
}