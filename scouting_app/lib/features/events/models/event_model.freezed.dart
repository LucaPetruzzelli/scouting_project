// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'event_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$EventModel {
  String get id;
  String get title;
  @JsonKey(name: 'start_date')
  DateTime get startDate;
  @JsonKey(name: 'end_date')
  DateTime get endDate;
  @JsonKey(name: 'created_by')
  String get createdBy;
  @JsonKey(name: 'created_at')
  DateTime get createdAt;
  String? get description;
  String? get location;
  @JsonKey(name: 'target_roles')
  List<String> get targetRoles;
  @JsonKey(name: 'target_branches')
  List<String> get targetBranches;
  @JsonKey(name: 'target_squads')
  List<String> get targetSquads;
  @JsonKey(name: 'target_users')
  List<String> get targetUsers;
  @JsonKey(name: 'logistics_user_ids')
  List<String> get logisticsUserIds;
  @JsonKey(name: 'event_type')
  String get eventType;
  double? get fee;
  @JsonKey(name: 'has_groups')
  bool get hasGroups;
  @JsonKey(name: 'groups_data')
  List<Map<String, dynamic>> get groupsData;

  /// Create a copy of EventModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $EventModelCopyWith<EventModel> get copyWith =>
      _$EventModelCopyWithImpl<EventModel>(this as EventModel, _$identity);

  /// Serializes this EventModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is EventModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.endDate, endDate) || other.endDate == endDate) &&
            (identical(other.createdBy, createdBy) ||
                other.createdBy == createdBy) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.location, location) ||
                other.location == location) &&
            const DeepCollectionEquality()
                .equals(other.targetRoles, targetRoles) &&
            const DeepCollectionEquality()
                .equals(other.targetBranches, targetBranches) &&
            const DeepCollectionEquality()
                .equals(other.targetSquads, targetSquads) &&
            const DeepCollectionEquality()
                .equals(other.targetUsers, targetUsers) &&
            const DeepCollectionEquality()
                .equals(other.logisticsUserIds, logisticsUserIds) &&
            (identical(other.eventType, eventType) ||
                other.eventType == eventType) &&
            (identical(other.fee, fee) || other.fee == fee) &&
            (identical(other.hasGroups, hasGroups) ||
                other.hasGroups == hasGroups) &&
            const DeepCollectionEquality()
                .equals(other.groupsData, groupsData));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      title,
      startDate,
      endDate,
      createdBy,
      createdAt,
      description,
      location,
      const DeepCollectionEquality().hash(targetRoles),
      const DeepCollectionEquality().hash(targetBranches),
      const DeepCollectionEquality().hash(targetSquads),
      const DeepCollectionEquality().hash(targetUsers),
      const DeepCollectionEquality().hash(logisticsUserIds),
      eventType,
      fee,
      hasGroups,
      const DeepCollectionEquality().hash(groupsData));

  @override
  String toString() {
    return 'EventModel(id: $id, title: $title, startDate: $startDate, endDate: $endDate, createdBy: $createdBy, createdAt: $createdAt, description: $description, location: $location, targetRoles: $targetRoles, targetBranches: $targetBranches, targetSquads: $targetSquads, targetUsers: $targetUsers, logisticsUserIds: $logisticsUserIds, eventType: $eventType, fee: $fee, hasGroups: $hasGroups, groupsData: $groupsData)';
  }
}

/// @nodoc
abstract mixin class $EventModelCopyWith<$Res> {
  factory $EventModelCopyWith(
          EventModel value, $Res Function(EventModel) _then) =
      _$EventModelCopyWithImpl;
  @useResult
  $Res call(
      {String id,
      String title,
      @JsonKey(name: 'start_date') DateTime startDate,
      @JsonKey(name: 'end_date') DateTime endDate,
      @JsonKey(name: 'created_by') String createdBy,
      @JsonKey(name: 'created_at') DateTime createdAt,
      String? description,
      String? location,
      @JsonKey(name: 'target_roles') List<String> targetRoles,
      @JsonKey(name: 'target_branches') List<String> targetBranches,
      @JsonKey(name: 'target_squads') List<String> targetSquads,
      @JsonKey(name: 'target_users') List<String> targetUsers,
      @JsonKey(name: 'logistics_user_ids') List<String> logisticsUserIds,
      @JsonKey(name: 'event_type') String eventType,
      double? fee,
      @JsonKey(name: 'has_groups') bool hasGroups,
      @JsonKey(name: 'groups_data') List<Map<String, dynamic>> groupsData});
}

/// @nodoc
class _$EventModelCopyWithImpl<$Res> implements $EventModelCopyWith<$Res> {
  _$EventModelCopyWithImpl(this._self, this._then);

  final EventModel _self;
  final $Res Function(EventModel) _then;

  /// Create a copy of EventModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? startDate = null,
    Object? endDate = null,
    Object? createdBy = null,
    Object? createdAt = null,
    Object? description = freezed,
    Object? location = freezed,
    Object? targetRoles = null,
    Object? targetBranches = null,
    Object? targetSquads = null,
    Object? targetUsers = null,
    Object? logisticsUserIds = null,
    Object? eventType = null,
    Object? fee = freezed,
    Object? hasGroups = null,
    Object? groupsData = null,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _self.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      startDate: null == startDate
          ? _self.startDate
          : startDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      endDate: null == endDate
          ? _self.endDate
          : endDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      createdBy: null == createdBy
          ? _self.createdBy
          : createdBy // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      description: freezed == description
          ? _self.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      location: freezed == location
          ? _self.location
          : location // ignore: cast_nullable_to_non_nullable
              as String?,
      targetRoles: null == targetRoles
          ? _self.targetRoles
          : targetRoles // ignore: cast_nullable_to_non_nullable
              as List<String>,
      targetBranches: null == targetBranches
          ? _self.targetBranches
          : targetBranches // ignore: cast_nullable_to_non_nullable
              as List<String>,
      targetSquads: null == targetSquads
          ? _self.targetSquads
          : targetSquads // ignore: cast_nullable_to_non_nullable
              as List<String>,
      targetUsers: null == targetUsers
          ? _self.targetUsers
          : targetUsers // ignore: cast_nullable_to_non_nullable
              as List<String>,
      logisticsUserIds: null == logisticsUserIds
          ? _self.logisticsUserIds
          : logisticsUserIds // ignore: cast_nullable_to_non_nullable
              as List<String>,
      eventType: null == eventType
          ? _self.eventType
          : eventType // ignore: cast_nullable_to_non_nullable
              as String,
      fee: freezed == fee
          ? _self.fee
          : fee // ignore: cast_nullable_to_non_nullable
              as double?,
      hasGroups: null == hasGroups
          ? _self.hasGroups
          : hasGroups // ignore: cast_nullable_to_non_nullable
              as bool,
      groupsData: null == groupsData
          ? _self.groupsData
          : groupsData // ignore: cast_nullable_to_non_nullable
              as List<Map<String, dynamic>>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _EventModel implements EventModel {
  const _EventModel(
      {required this.id,
      required this.title,
      @JsonKey(name: 'start_date') required this.startDate,
      @JsonKey(name: 'end_date') required this.endDate,
      @JsonKey(name: 'created_by') required this.createdBy,
      @JsonKey(name: 'created_at') required this.createdAt,
      this.description,
      this.location,
      @JsonKey(name: 'target_roles') final List<String> targetRoles = const [],
      @JsonKey(name: 'target_branches')
      final List<String> targetBranches = const [],
      @JsonKey(name: 'target_squads')
      final List<String> targetSquads = const [],
      @JsonKey(name: 'target_users') final List<String> targetUsers = const [],
      @JsonKey(name: 'logistics_user_ids')
      final List<String> logisticsUserIds = const [],
      @JsonKey(name: 'event_type') this.eventType = 'Riunione',
      this.fee,
      @JsonKey(name: 'has_groups') this.hasGroups = false,
      @JsonKey(name: 'groups_data')
      final List<Map<String, dynamic>> groupsData = const []})
      : _targetRoles = targetRoles,
        _targetBranches = targetBranches,
        _targetSquads = targetSquads,
        _targetUsers = targetUsers,
        _logisticsUserIds = logisticsUserIds,
        _groupsData = groupsData;
  factory _EventModel.fromJson(Map<String, dynamic> json) =>
      _$EventModelFromJson(json);

  @override
  final String id;
  @override
  final String title;
  @override
  @JsonKey(name: 'start_date')
  final DateTime startDate;
  @override
  @JsonKey(name: 'end_date')
  final DateTime endDate;
  @override
  @JsonKey(name: 'created_by')
  final String createdBy;
  @override
  @JsonKey(name: 'created_at')
  final DateTime createdAt;
  @override
  final String? description;
  @override
  final String? location;
  final List<String> _targetRoles;
  @override
  @JsonKey(name: 'target_roles')
  List<String> get targetRoles {
    if (_targetRoles is EqualUnmodifiableListView) return _targetRoles;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_targetRoles);
  }

  final List<String> _targetBranches;
  @override
  @JsonKey(name: 'target_branches')
  List<String> get targetBranches {
    if (_targetBranches is EqualUnmodifiableListView) return _targetBranches;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_targetBranches);
  }

  final List<String> _targetSquads;
  @override
  @JsonKey(name: 'target_squads')
  List<String> get targetSquads {
    if (_targetSquads is EqualUnmodifiableListView) return _targetSquads;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_targetSquads);
  }

  final List<String> _targetUsers;
  @override
  @JsonKey(name: 'target_users')
  List<String> get targetUsers {
    if (_targetUsers is EqualUnmodifiableListView) return _targetUsers;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_targetUsers);
  }

  final List<String> _logisticsUserIds;
  @override
  @JsonKey(name: 'logistics_user_ids')
  List<String> get logisticsUserIds {
    if (_logisticsUserIds is EqualUnmodifiableListView)
      return _logisticsUserIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_logisticsUserIds);
  }

  @override
  @JsonKey(name: 'event_type')
  final String eventType;
  @override
  final double? fee;
  @override
  @JsonKey(name: 'has_groups')
  final bool hasGroups;
  final List<Map<String, dynamic>> _groupsData;
  @override
  @JsonKey(name: 'groups_data')
  List<Map<String, dynamic>> get groupsData {
    if (_groupsData is EqualUnmodifiableListView) return _groupsData;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_groupsData);
  }

  /// Create a copy of EventModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$EventModelCopyWith<_EventModel> get copyWith =>
      __$EventModelCopyWithImpl<_EventModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$EventModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _EventModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.endDate, endDate) || other.endDate == endDate) &&
            (identical(other.createdBy, createdBy) ||
                other.createdBy == createdBy) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.location, location) ||
                other.location == location) &&
            const DeepCollectionEquality()
                .equals(other._targetRoles, _targetRoles) &&
            const DeepCollectionEquality()
                .equals(other._targetBranches, _targetBranches) &&
            const DeepCollectionEquality()
                .equals(other._targetSquads, _targetSquads) &&
            const DeepCollectionEquality()
                .equals(other._targetUsers, _targetUsers) &&
            const DeepCollectionEquality()
                .equals(other._logisticsUserIds, _logisticsUserIds) &&
            (identical(other.eventType, eventType) ||
                other.eventType == eventType) &&
            (identical(other.fee, fee) || other.fee == fee) &&
            (identical(other.hasGroups, hasGroups) ||
                other.hasGroups == hasGroups) &&
            const DeepCollectionEquality()
                .equals(other._groupsData, _groupsData));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      title,
      startDate,
      endDate,
      createdBy,
      createdAt,
      description,
      location,
      const DeepCollectionEquality().hash(_targetRoles),
      const DeepCollectionEquality().hash(_targetBranches),
      const DeepCollectionEquality().hash(_targetSquads),
      const DeepCollectionEquality().hash(_targetUsers),
      const DeepCollectionEquality().hash(_logisticsUserIds),
      eventType,
      fee,
      hasGroups,
      const DeepCollectionEquality().hash(_groupsData));

  @override
  String toString() {
    return 'EventModel(id: $id, title: $title, startDate: $startDate, endDate: $endDate, createdBy: $createdBy, createdAt: $createdAt, description: $description, location: $location, targetRoles: $targetRoles, targetBranches: $targetBranches, targetSquads: $targetSquads, targetUsers: $targetUsers, logisticsUserIds: $logisticsUserIds, eventType: $eventType, fee: $fee, hasGroups: $hasGroups, groupsData: $groupsData)';
  }
}

/// @nodoc
abstract mixin class _$EventModelCopyWith<$Res>
    implements $EventModelCopyWith<$Res> {
  factory _$EventModelCopyWith(
          _EventModel value, $Res Function(_EventModel) _then) =
      __$EventModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String id,
      String title,
      @JsonKey(name: 'start_date') DateTime startDate,
      @JsonKey(name: 'end_date') DateTime endDate,
      @JsonKey(name: 'created_by') String createdBy,
      @JsonKey(name: 'created_at') DateTime createdAt,
      String? description,
      String? location,
      @JsonKey(name: 'target_roles') List<String> targetRoles,
      @JsonKey(name: 'target_branches') List<String> targetBranches,
      @JsonKey(name: 'target_squads') List<String> targetSquads,
      @JsonKey(name: 'target_users') List<String> targetUsers,
      @JsonKey(name: 'logistics_user_ids') List<String> logisticsUserIds,
      @JsonKey(name: 'event_type') String eventType,
      double? fee,
      @JsonKey(name: 'has_groups') bool hasGroups,
      @JsonKey(name: 'groups_data') List<Map<String, dynamic>> groupsData});
}

/// @nodoc
class __$EventModelCopyWithImpl<$Res> implements _$EventModelCopyWith<$Res> {
  __$EventModelCopyWithImpl(this._self, this._then);

  final _EventModel _self;
  final $Res Function(_EventModel) _then;

  /// Create a copy of EventModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? startDate = null,
    Object? endDate = null,
    Object? createdBy = null,
    Object? createdAt = null,
    Object? description = freezed,
    Object? location = freezed,
    Object? targetRoles = null,
    Object? targetBranches = null,
    Object? targetSquads = null,
    Object? targetUsers = null,
    Object? logisticsUserIds = null,
    Object? eventType = null,
    Object? fee = freezed,
    Object? hasGroups = null,
    Object? groupsData = null,
  }) {
    return _then(_EventModel(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _self.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      startDate: null == startDate
          ? _self.startDate
          : startDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      endDate: null == endDate
          ? _self.endDate
          : endDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      createdBy: null == createdBy
          ? _self.createdBy
          : createdBy // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      description: freezed == description
          ? _self.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      location: freezed == location
          ? _self.location
          : location // ignore: cast_nullable_to_non_nullable
              as String?,
      targetRoles: null == targetRoles
          ? _self._targetRoles
          : targetRoles // ignore: cast_nullable_to_non_nullable
              as List<String>,
      targetBranches: null == targetBranches
          ? _self._targetBranches
          : targetBranches // ignore: cast_nullable_to_non_nullable
              as List<String>,
      targetSquads: null == targetSquads
          ? _self._targetSquads
          : targetSquads // ignore: cast_nullable_to_non_nullable
              as List<String>,
      targetUsers: null == targetUsers
          ? _self._targetUsers
          : targetUsers // ignore: cast_nullable_to_non_nullable
              as List<String>,
      logisticsUserIds: null == logisticsUserIds
          ? _self._logisticsUserIds
          : logisticsUserIds // ignore: cast_nullable_to_non_nullable
              as List<String>,
      eventType: null == eventType
          ? _self.eventType
          : eventType // ignore: cast_nullable_to_non_nullable
              as String,
      fee: freezed == fee
          ? _self.fee
          : fee // ignore: cast_nullable_to_non_nullable
              as double?,
      hasGroups: null == hasGroups
          ? _self.hasGroups
          : hasGroups // ignore: cast_nullable_to_non_nullable
              as bool,
      groupsData: null == groupsData
          ? _self._groupsData
          : groupsData // ignore: cast_nullable_to_non_nullable
              as List<Map<String, dynamic>>,
    ));
  }
}

// dart format on
