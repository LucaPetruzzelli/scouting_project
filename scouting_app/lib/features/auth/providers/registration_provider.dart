// Package imports:
import 'package:freezed_annotation/freezed_annotation.dart';

part 'registration_provider.freezed.dart';
part 'registration_provider.g.dart';

/// State for the multi-step registration process.
/// Contains user personal information being collected during registration.
@freezed
class RegistrationState with _$RegistrationState {
  /// Creates a [RegistrationState] with the provided user information.
  const factory RegistrationState({
    /// User's first name (nome)
    required String nome,

    /// User's last name (cognome)
    required String cognome,

    /// User's gender (genere) - 'M', 'F', or null if not specified
    String? genere,

    /// User's date of birth (dataDiNascita)
    DateTime? dataDiNascita,

    /// User's scouting branch (branch)
    String? branch,
  }) = _RegistrationState;

  /// Creates a [RegistrationState] from a JSON map.
  factory RegistrationState.fromJson(Map<String, dynamic> json) =>
      _$RegistrationStateFromJson(json);
}
