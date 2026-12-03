// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'anno_associativo.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AnnoAssociativo {
  int get annoInizio; // es. 2025 per A.A. 2025-2026
  String get displayName; // es. "A.A. 2025-2026"
  bool get hasData;
  @JsonKey(name: 'dataInizio')
  DateTime get dataInizio;
  @JsonKey(name: 'dataFine')
  DateTime get dataFine;
  @JsonKey(name: 'totaleSoci')
  int get totaleSoci;
  @JsonKey(name: 'totaleCapi')
  int get totaleCapi;
  @JsonKey(name: 'totaleEventi')
  int get totaleEventi;
  @JsonKey(name: 'totaleQuoteIncassate')
  int get totaleQuoteIncassate;

  /// Create a copy of AnnoAssociativo
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AnnoAssociativoCopyWith<AnnoAssociativo> get copyWith =>
      _$AnnoAssociativoCopyWithImpl<AnnoAssociativo>(
          this as AnnoAssociativo, _$identity);

  /// Serializes this AnnoAssociativo to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AnnoAssociativo &&
            (identical(other.annoInizio, annoInizio) ||
                other.annoInizio == annoInizio) &&
            (identical(other.displayName, displayName) ||
                other.displayName == displayName) &&
            (identical(other.hasData, hasData) || other.hasData == hasData) &&
            (identical(other.dataInizio, dataInizio) ||
                other.dataInizio == dataInizio) &&
            (identical(other.dataFine, dataFine) ||
                other.dataFine == dataFine) &&
            (identical(other.totaleSoci, totaleSoci) ||
                other.totaleSoci == totaleSoci) &&
            (identical(other.totaleCapi, totaleCapi) ||
                other.totaleCapi == totaleCapi) &&
            (identical(other.totaleEventi, totaleEventi) ||
                other.totaleEventi == totaleEventi) &&
            (identical(other.totaleQuoteIncassate, totaleQuoteIncassate) ||
                other.totaleQuoteIncassate == totaleQuoteIncassate));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      annoInizio,
      displayName,
      hasData,
      dataInizio,
      dataFine,
      totaleSoci,
      totaleCapi,
      totaleEventi,
      totaleQuoteIncassate);

  @override
  String toString() {
    return 'AnnoAssociativo(annoInizio: $annoInizio, displayName: $displayName, hasData: $hasData, dataInizio: $dataInizio, dataFine: $dataFine, totaleSoci: $totaleSoci, totaleCapi: $totaleCapi, totaleEventi: $totaleEventi, totaleQuoteIncassate: $totaleQuoteIncassate)';
  }
}

/// @nodoc
abstract mixin class $AnnoAssociativoCopyWith<$Res> {
  factory $AnnoAssociativoCopyWith(
          AnnoAssociativo value, $Res Function(AnnoAssociativo) _then) =
      _$AnnoAssociativoCopyWithImpl;
  @useResult
  $Res call(
      {int annoInizio,
      String displayName,
      bool hasData,
      @JsonKey(name: 'dataInizio') DateTime dataInizio,
      @JsonKey(name: 'dataFine') DateTime dataFine,
      @JsonKey(name: 'totaleSoci') int totaleSoci,
      @JsonKey(name: 'totaleCapi') int totaleCapi,
      @JsonKey(name: 'totaleEventi') int totaleEventi,
      @JsonKey(name: 'totaleQuoteIncassate') int totaleQuoteIncassate});
}

/// @nodoc
class _$AnnoAssociativoCopyWithImpl<$Res>
    implements $AnnoAssociativoCopyWith<$Res> {
  _$AnnoAssociativoCopyWithImpl(this._self, this._then);

  final AnnoAssociativo _self;
  final $Res Function(AnnoAssociativo) _then;

  /// Create a copy of AnnoAssociativo
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? annoInizio = null,
    Object? displayName = null,
    Object? hasData = null,
    Object? dataInizio = null,
    Object? dataFine = null,
    Object? totaleSoci = null,
    Object? totaleCapi = null,
    Object? totaleEventi = null,
    Object? totaleQuoteIncassate = null,
  }) {
    return _then(_self.copyWith(
      annoInizio: null == annoInizio
          ? _self.annoInizio
          : annoInizio // ignore: cast_nullable_to_non_nullable
              as int,
      displayName: null == displayName
          ? _self.displayName
          : displayName // ignore: cast_nullable_to_non_nullable
              as String,
      hasData: null == hasData
          ? _self.hasData
          : hasData // ignore: cast_nullable_to_non_nullable
              as bool,
      dataInizio: null == dataInizio
          ? _self.dataInizio
          : dataInizio // ignore: cast_nullable_to_non_nullable
              as DateTime,
      dataFine: null == dataFine
          ? _self.dataFine
          : dataFine // ignore: cast_nullable_to_non_nullable
              as DateTime,
      totaleSoci: null == totaleSoci
          ? _self.totaleSoci
          : totaleSoci // ignore: cast_nullable_to_non_nullable
              as int,
      totaleCapi: null == totaleCapi
          ? _self.totaleCapi
          : totaleCapi // ignore: cast_nullable_to_non_nullable
              as int,
      totaleEventi: null == totaleEventi
          ? _self.totaleEventi
          : totaleEventi // ignore: cast_nullable_to_non_nullable
              as int,
      totaleQuoteIncassate: null == totaleQuoteIncassate
          ? _self.totaleQuoteIncassate
          : totaleQuoteIncassate // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _AnnoAssociativo implements AnnoAssociativo {
  const _AnnoAssociativo(
      {required this.annoInizio,
      required this.displayName,
      required this.hasData,
      @JsonKey(name: 'dataInizio') required this.dataInizio,
      @JsonKey(name: 'dataFine') required this.dataFine,
      @JsonKey(name: 'totaleSoci') this.totaleSoci = 0,
      @JsonKey(name: 'totaleCapi') this.totaleCapi = 0,
      @JsonKey(name: 'totaleEventi') this.totaleEventi = 0,
      @JsonKey(name: 'totaleQuoteIncassate') this.totaleQuoteIncassate = 0});
  factory _AnnoAssociativo.fromJson(Map<String, dynamic> json) =>
      _$AnnoAssociativoFromJson(json);

  @override
  final int annoInizio;
// es. 2025 per A.A. 2025-2026
  @override
  final String displayName;
// es. "A.A. 2025-2026"
  @override
  final bool hasData;
  @override
  @JsonKey(name: 'dataInizio')
  final DateTime dataInizio;
  @override
  @JsonKey(name: 'dataFine')
  final DateTime dataFine;
  @override
  @JsonKey(name: 'totaleSoci')
  final int totaleSoci;
  @override
  @JsonKey(name: 'totaleCapi')
  final int totaleCapi;
  @override
  @JsonKey(name: 'totaleEventi')
  final int totaleEventi;
  @override
  @JsonKey(name: 'totaleQuoteIncassate')
  final int totaleQuoteIncassate;

  /// Create a copy of AnnoAssociativo
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$AnnoAssociativoCopyWith<_AnnoAssociativo> get copyWith =>
      __$AnnoAssociativoCopyWithImpl<_AnnoAssociativo>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$AnnoAssociativoToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _AnnoAssociativo &&
            (identical(other.annoInizio, annoInizio) ||
                other.annoInizio == annoInizio) &&
            (identical(other.displayName, displayName) ||
                other.displayName == displayName) &&
            (identical(other.hasData, hasData) || other.hasData == hasData) &&
            (identical(other.dataInizio, dataInizio) ||
                other.dataInizio == dataInizio) &&
            (identical(other.dataFine, dataFine) ||
                other.dataFine == dataFine) &&
            (identical(other.totaleSoci, totaleSoci) ||
                other.totaleSoci == totaleSoci) &&
            (identical(other.totaleCapi, totaleCapi) ||
                other.totaleCapi == totaleCapi) &&
            (identical(other.totaleEventi, totaleEventi) ||
                other.totaleEventi == totaleEventi) &&
            (identical(other.totaleQuoteIncassate, totaleQuoteIncassate) ||
                other.totaleQuoteIncassate == totaleQuoteIncassate));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      annoInizio,
      displayName,
      hasData,
      dataInizio,
      dataFine,
      totaleSoci,
      totaleCapi,
      totaleEventi,
      totaleQuoteIncassate);

  @override
  String toString() {
    return 'AnnoAssociativo(annoInizio: $annoInizio, displayName: $displayName, hasData: $hasData, dataInizio: $dataInizio, dataFine: $dataFine, totaleSoci: $totaleSoci, totaleCapi: $totaleCapi, totaleEventi: $totaleEventi, totaleQuoteIncassate: $totaleQuoteIncassate)';
  }
}

/// @nodoc
abstract mixin class _$AnnoAssociativoCopyWith<$Res>
    implements $AnnoAssociativoCopyWith<$Res> {
  factory _$AnnoAssociativoCopyWith(
          _AnnoAssociativo value, $Res Function(_AnnoAssociativo) _then) =
      __$AnnoAssociativoCopyWithImpl;
  @override
  @useResult
  $Res call(
      {int annoInizio,
      String displayName,
      bool hasData,
      @JsonKey(name: 'dataInizio') DateTime dataInizio,
      @JsonKey(name: 'dataFine') DateTime dataFine,
      @JsonKey(name: 'totaleSoci') int totaleSoci,
      @JsonKey(name: 'totaleCapi') int totaleCapi,
      @JsonKey(name: 'totaleEventi') int totaleEventi,
      @JsonKey(name: 'totaleQuoteIncassate') int totaleQuoteIncassate});
}

/// @nodoc
class __$AnnoAssociativoCopyWithImpl<$Res>
    implements _$AnnoAssociativoCopyWith<$Res> {
  __$AnnoAssociativoCopyWithImpl(this._self, this._then);

  final _AnnoAssociativo _self;
  final $Res Function(_AnnoAssociativo) _then;

  /// Create a copy of AnnoAssociativo
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? annoInizio = null,
    Object? displayName = null,
    Object? hasData = null,
    Object? dataInizio = null,
    Object? dataFine = null,
    Object? totaleSoci = null,
    Object? totaleCapi = null,
    Object? totaleEventi = null,
    Object? totaleQuoteIncassate = null,
  }) {
    return _then(_AnnoAssociativo(
      annoInizio: null == annoInizio
          ? _self.annoInizio
          : annoInizio // ignore: cast_nullable_to_non_nullable
              as int,
      displayName: null == displayName
          ? _self.displayName
          : displayName // ignore: cast_nullable_to_non_nullable
              as String,
      hasData: null == hasData
          ? _self.hasData
          : hasData // ignore: cast_nullable_to_non_nullable
              as bool,
      dataInizio: null == dataInizio
          ? _self.dataInizio
          : dataInizio // ignore: cast_nullable_to_non_nullable
              as DateTime,
      dataFine: null == dataFine
          ? _self.dataFine
          : dataFine // ignore: cast_nullable_to_non_nullable
              as DateTime,
      totaleSoci: null == totaleSoci
          ? _self.totaleSoci
          : totaleSoci // ignore: cast_nullable_to_non_nullable
              as int,
      totaleCapi: null == totaleCapi
          ? _self.totaleCapi
          : totaleCapi // ignore: cast_nullable_to_non_nullable
              as int,
      totaleEventi: null == totaleEventi
          ? _self.totaleEventi
          : totaleEventi // ignore: cast_nullable_to_non_nullable
              as int,
      totaleQuoteIncassate: null == totaleQuoteIncassate
          ? _self.totaleQuoteIncassate
          : totaleQuoteIncassate // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

// dart format on
