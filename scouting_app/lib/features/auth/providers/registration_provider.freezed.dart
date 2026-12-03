// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'registration_provider.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RegistrationState {
  String get nome;
  String get cognome;
  String? get genere;
  DateTime? get dataDiNascita;
  String? get branch;

  /// Create a copy of RegistrationState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $RegistrationStateCopyWith<RegistrationState> get copyWith =>
      _$RegistrationStateCopyWithImpl<RegistrationState>(
          this as RegistrationState, _$identity);

  /// Serializes this RegistrationState to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is RegistrationState &&
            (identical(other.nome, nome) || other.nome == nome) &&
            (identical(other.cognome, cognome) || other.cognome == cognome) &&
            (identical(other.genere, genere) || other.genere == genere) &&
            (identical(other.dataDiNascita, dataDiNascita) ||
                other.dataDiNascita == dataDiNascita) &&
            (identical(other.branch, branch) || other.branch == branch));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, nome, cognome, genere, dataDiNascita, branch);

  @override
  String toString() {
    return 'RegistrationState(nome: $nome, cognome: $cognome, genere: $genere, dataDiNascita: $dataDiNascita, branch: $branch)';
  }
}

/// @nodoc
abstract mixin class $RegistrationStateCopyWith<$Res> {
  factory $RegistrationStateCopyWith(
          RegistrationState value, $Res Function(RegistrationState) _then) =
      _$RegistrationStateCopyWithImpl;
  @useResult
  $Res call(
      {String nome,
      String cognome,
      String? genere,
      DateTime? dataDiNascita,
      String? branch});
}

/// @nodoc
class _$RegistrationStateCopyWithImpl<$Res>
    implements $RegistrationStateCopyWith<$Res> {
  _$RegistrationStateCopyWithImpl(this._self, this._then);

  final RegistrationState _self;
  final $Res Function(RegistrationState) _then;

  /// Create a copy of RegistrationState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? nome = null,
    Object? cognome = null,
    Object? genere = freezed,
    Object? dataDiNascita = freezed,
    Object? branch = freezed,
  }) {
    return _then(_self.copyWith(
      nome: null == nome
          ? _self.nome
          : nome // ignore: cast_nullable_to_non_nullable
              as String,
      cognome: null == cognome
          ? _self.cognome
          : cognome // ignore: cast_nullable_to_non_nullable
              as String,
      genere: freezed == genere
          ? _self.genere
          : genere // ignore: cast_nullable_to_non_nullable
              as String?,
      dataDiNascita: freezed == dataDiNascita
          ? _self.dataDiNascita
          : dataDiNascita // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      branch: freezed == branch
          ? _self.branch
          : branch // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _RegistrationState implements RegistrationState {
  const _RegistrationState(
      {required this.nome,
      required this.cognome,
      this.genere,
      this.dataDiNascita,
      this.branch});
  factory _RegistrationState.fromJson(Map<String, dynamic> json) =>
      _$RegistrationStateFromJson(json);

  @override
  final String nome;
  @override
  final String cognome;
  @override
  final String? genere;
  @override
  final DateTime? dataDiNascita;
  @override
  final String? branch;

  /// Create a copy of RegistrationState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$RegistrationStateCopyWith<_RegistrationState> get copyWith =>
      __$RegistrationStateCopyWithImpl<_RegistrationState>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$RegistrationStateToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _RegistrationState &&
            (identical(other.nome, nome) || other.nome == nome) &&
            (identical(other.cognome, cognome) || other.cognome == cognome) &&
            (identical(other.genere, genere) || other.genere == genere) &&
            (identical(other.dataDiNascita, dataDiNascita) ||
                other.dataDiNascita == dataDiNascita) &&
            (identical(other.branch, branch) || other.branch == branch));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, nome, cognome, genere, dataDiNascita, branch);

  @override
  String toString() {
    return 'RegistrationState(nome: $nome, cognome: $cognome, genere: $genere, dataDiNascita: $dataDiNascita, branch: $branch)';
  }
}

/// @nodoc
abstract mixin class _$RegistrationStateCopyWith<$Res>
    implements $RegistrationStateCopyWith<$Res> {
  factory _$RegistrationStateCopyWith(
          _RegistrationState value, $Res Function(_RegistrationState) _then) =
      __$RegistrationStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String nome,
      String cognome,
      String? genere,
      DateTime? dataDiNascita,
      String? branch});
}

/// @nodoc
class __$RegistrationStateCopyWithImpl<$Res>
    implements _$RegistrationStateCopyWith<$Res> {
  __$RegistrationStateCopyWithImpl(this._self, this._then);

  final _RegistrationState _self;
  final $Res Function(_RegistrationState) _then;

  /// Create a copy of RegistrationState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? nome = null,
    Object? cognome = null,
    Object? genere = freezed,
    Object? dataDiNascita = freezed,
    Object? branch = freezed,
  }) {
    return _then(_RegistrationState(
      nome: null == nome
          ? _self.nome
          : nome // ignore: cast_nullable_to_non_nullable
              as String,
      cognome: null == cognome
          ? _self.cognome
          : cognome // ignore: cast_nullable_to_non_nullable
              as String,
      genere: freezed == genere
          ? _self.genere
          : genere // ignore: cast_nullable_to_non_nullable
              as String?,
      dataDiNascita: freezed == dataDiNascita
          ? _self.dataDiNascita
          : dataDiNascita // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      branch: freezed == branch
          ? _self.branch
          : branch // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
