/// Data model for representing a fiscal year (Anno Associativo).
/// L'anno associativo va da settembre ad agosto (es. set 2025 - ago 2026 = A.A. 2025-2026)
library;

// Package imports:
import 'package:freezed_annotation/freezed_annotation.dart';

part 'anno_associativo.freezed.dart';
part 'anno_associativo.g.dart';

// The @JsonKey annotation is placed on factory parameters in a Freezed class.
// These annotations are valid for Freezed classes but very_good_analysis flags them.
// ignore_for_file: invalid_annotation_target

/// Data model for representing a fiscal year (Anno Associativo).
/// L'anno associativo va da settembre ad agosto (es. set 2025 - ago 2026 = A.A. 2025-2026)
@freezed
class AnnoAssociativo with _$AnnoAssociativo {
  /// Creates an [AnnoAssociativo] representing a fiscal year.
  const factory AnnoAssociativo({
    /// The starting year of the fiscal year (e.g., 2025 for A.A. 2025-2026).
    required int annoInizio,

    /// Display name for the fiscal year (e.g., "A.A. 2025-2026").
    required String displayName,

    /// Whether the fiscal year has data available.
    required bool hasData,

    /// Start date of the fiscal year (September 1st).
    @JsonKey(name: 'dataInizio') required DateTime dataInizio,

    /// End date of the fiscal year (August 31st at 23:59:59).
    @JsonKey(name: 'dataFine') required DateTime dataFine,

    /// Total number of members in this fiscal year.
    @Default(0) @JsonKey(name: 'totaleSoci') int totaleSoci,

    /// Total number of leaders (capi) in this fiscal year.
    @Default(0) @JsonKey(name: 'totaleCapi') int totaleCapi,

    /// Total number of events in this fiscal year.
    @Default(0) @JsonKey(name: 'totaleEventi') int totaleEventi,

    /// Total amount of payments received in this fiscal year.
    @Default(0) @JsonKey(name: 'totaleQuoteIncassate') int totaleQuoteIncassate,
  }) = _AnnoAssociativo;

  /// Creates an [AnnoAssociativo] from a JSON map.
  factory AnnoAssociativo.fromJson(Map<String, dynamic> json) =>
      _$AnnoAssociativoFromJson(json);
}

/// Extension for calculating the current fiscal year.
extension AnnoAssociativoUtils on DateTime {
  /// Returns the starting year of the current fiscal year.
  /// Es: se oggi è novembre 2025 -> 2025 (A.A. 2025-2026)
  ///     se oggi è maggio 2026 -> 2025 (A.A. 2025-2026)
  ///     se oggi è settembre 2026 -> 2026 (A.A. 2026-2027)
  int get currentAnnoAssociativoInizio {
    // Se siamo da settembre in poi, l'anno associativo inizia quest'anno
    // Se siamo prima di settembre, l'anno associativo è iniziato l'anno scorso
    return month >= 9 ? year : year - 1;
  }

  /// Returns the display string for the current fiscal year.
  String get currentAnnoAssociativoDisplay {
    final inizio = currentAnnoAssociativoInizio;
    return 'A.A. $inizio-${inizio + 1}';
  }

  /// Returns the start date of the fiscal year (September 1st).
  DateTime get annoAssociativoInizio {
    final annoInizio = currentAnnoAssociativoInizio;
    return DateTime(annoInizio, 9);
  }

  /// Returns the end date of the fiscal year (August 31st at 23:59:59).
  DateTime get annoAssociativoFine {
    final annoInizio = currentAnnoAssociativoInizio;
    return DateTime(annoInizio + 1, 8, 31, 23, 59, 59);
  }
}
