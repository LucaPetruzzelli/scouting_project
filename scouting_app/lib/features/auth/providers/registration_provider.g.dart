// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'registration_provider.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RegistrationState _$RegistrationStateFromJson(Map<String, dynamic> json) =>
    _RegistrationState(
      nome: json['nome'] as String,
      cognome: json['cognome'] as String,
      genere: json['genere'] as String?,
      dataDiNascita: json['dataDiNascita'] == null
          ? null
          : DateTime.parse(json['dataDiNascita'] as String),
      branch: json['branch'] as String?,
    );

Map<String, dynamic> _$RegistrationStateToJson(_RegistrationState instance) =>
    <String, dynamic>{
      'nome': instance.nome,
      'cognome': instance.cognome,
      'genere': instance.genere,
      'dataDiNascita': instance.dataDiNascita?.toIso8601String(),
      'branch': instance.branch,
    };
