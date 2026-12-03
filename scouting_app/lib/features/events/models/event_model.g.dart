// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'event_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_EventModel _$EventModelFromJson(Map<String, dynamic> json) => _EventModel(
      id: json['id'] as String,
      title: json['title'] as String,
      startDate: DateTime.parse(json['start_date'] as String),
      endDate: DateTime.parse(json['end_date'] as String),
      createdBy: json['created_by'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
      description: json['description'] as String?,
      location: json['location'] as String?,
      targetRoles: (json['target_roles'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      targetBranches: (json['target_branches'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      targetSquads: (json['target_squads'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      targetUsers: (json['target_users'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      logisticsUserIds: (json['logistics_user_ids'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      eventType: json['event_type'] as String? ?? 'Riunione',
      fee: (json['fee'] as num?)?.toDouble(),
      hasGroups: json['has_groups'] as bool? ?? false,
      groupsData: (json['groups_data'] as List<dynamic>?)
              ?.map((e) => e as Map<String, dynamic>)
              .toList() ??
          const [],
    );

Map<String, dynamic> _$EventModelToJson(_EventModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'start_date': instance.startDate.toIso8601String(),
      'end_date': instance.endDate.toIso8601String(),
      'created_by': instance.createdBy,
      'created_at': instance.createdAt.toIso8601String(),
      'description': instance.description,
      'location': instance.location,
      'target_roles': instance.targetRoles,
      'target_branches': instance.targetBranches,
      'target_squads': instance.targetSquads,
      'target_users': instance.targetUsers,
      'logistics_user_ids': instance.logisticsUserIds,
      'event_type': instance.eventType,
      'fee': instance.fee,
      'has_groups': instance.hasGroups,
      'groups_data': instance.groupsData,
    };
