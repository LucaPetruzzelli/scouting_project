// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'anno_associativo.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AnnoAssociativo _$AnnoAssociativoFromJson(Map<String, dynamic> json) =>
    _AnnoAssociativo(
      annoInizio: (json['annoInizio'] as num).toInt(),
      displayName: json['displayName'] as String,
      hasData: json['hasData'] as bool,
      dataInizio: DateTime.parse(json['dataInizio'] as String),
      dataFine: DateTime.parse(json['dataFine'] as String),
      totaleSoci: (json['totaleSoci'] as num?)?.toInt() ?? 0,
      totaleCapi: (json['totaleCapi'] as num?)?.toInt() ?? 0,
      totaleEventi: (json['totaleEventi'] as num?)?.toInt() ?? 0,
      totaleQuoteIncassate:
          (json['totaleQuoteIncassate'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$AnnoAssociativoToJson(_AnnoAssociativo instance) =>
    <String, dynamic>{
      'annoInizio': instance.annoInizio,
      'displayName': instance.displayName,
      'hasData': instance.hasData,
      'dataInizio': instance.dataInizio.toIso8601String(),
      'dataFine': instance.dataFine.toIso8601String(),
      'totaleSoci': instance.totaleSoci,
      'totaleCapi': instance.totaleCapi,
      'totaleEventi': instance.totaleEventi,
      'totaleQuoteIncassate': instance.totaleQuoteIncassate,
    };
