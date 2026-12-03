// Package imports:
import 'package:freezed_annotation/freezed_annotation.dart';

// Suppress invalid_annotation_target warnings for @Default and @JsonKey annotations.
// These annotations are valid for Freezed classes but very_good_analysis flags them.
// ignore_for_file: invalid_annotation_target

part 'event_model.freezed.dart';
part 'event_model.g.dart';

/// Data model for an event in the scouting app.
///
/// Represents events like meetings, excursions, activities, and competitions
/// with logistics coordination (fees, groups, user assignments).
@freezed
class EventModel with _$EventModel {
  /// Creates an [EventModel] with the required event details.
  const factory EventModel({
    /// Unique identifier for the event.
    required String id,

    /// Event title/name.
    required String title,

    /// Start date and time of the event.
    @JsonKey(name: 'start_date') required DateTime startDate,

    /// End date and time of the event.
    @JsonKey(name: 'end_date') required DateTime endDate,

    /// User ID of the event creator.
    @JsonKey(name: 'created_by') required String createdBy,

    /// Creation timestamp.
    @JsonKey(name: 'created_at') required DateTime createdAt,

    /// Optional event description.
    String? description,

    /// Optional event location.
    String? location,

    /// List of target roles for this event.
    @Default([]) @JsonKey(name: 'target_roles') List<String> targetRoles,

    /// List of target branches.
    @Default([]) @JsonKey(name: 'target_branches') List<String> targetBranches,

    /// List of target squad numbers.
    @Default([]) @JsonKey(name: 'target_squads') List<String> targetSquads,

    /// List of target user IDs.
    @Default([]) @JsonKey(name: 'target_users') List<String> targetUsers,

    /// List of logistics coordinator user IDs.
    @Default([])
    @JsonKey(name: 'logistics_user_ids')
    List<String> logisticsUserIds,

    /// Type of event (default: 'Riunione').
    @Default('Riunione') @JsonKey(name: 'event_type') String eventType,

    /// Optional event fee.
    double? fee,

    /// Whether the event has groups configuration.
    @Default(false) @JsonKey(name: 'has_groups') bool hasGroups,

    /// Group data for events with group functionality.
    @Default([])
    @JsonKey(name: 'groups_data')
    List<Map<String, dynamic>> groupsData,
  }) = _EventModel;

  /// Creates an [EventModel] from a JSON map.
  factory EventModel.fromJson(Map<String, dynamic> json) =>
      _$EventModelFromJson(json);
}

/// Extension per metodi di convenienza.
extension EventModelX on EventModel {
  /// Check if a user is a logistics member for this event.
  bool isLogisticsMember(String userId) => logisticsUserIds.contains(userId);

  /// Factory method to create event with logistics user IDs already loaded.
  static EventModel withLogistics({
    /// Unique identifier for the event.
    required String id,

    /// Event title/name.
    required String title,

    /// Start date and time of the event.
    required DateTime startDate,

    /// End date and time of the event.
    required DateTime endDate,

    /// User ID of the event creator.
    required String createdBy,

    /// List of target roles for this event.
    required List<String> targetRoles,

    /// List of target branches.
    required List<String> targetBranches,

    /// List of target squad numbers.
    required List<String> targetSquads,

    /// List of target user IDs.
    required List<String> targetUsers,

    /// Creation timestamp.
    required DateTime createdAt,

    /// Optional event description.
    String? description,

    /// Optional event location.
    String? location,

    /// List of logistics coordinator user IDs.
    List<String> logisticsUserIds = const [],

    /// Type of event.
    String eventType = 'Riunione',

    /// Optional event fee.
    double? fee,

    /// Whether the event has groups configuration.
    bool hasGroups = false,

    /// Group data for events with group functionality.
    List<Map<String, dynamic>> groupsData = const [],
  }) {
    return EventModel(
      id: id,
      title: title,
      description: description,
      startDate: startDate,
      endDate: endDate,
      location: location,
      createdBy: createdBy,
      targetRoles: targetRoles,
      targetBranches: targetBranches,
      targetSquads: targetSquads,
      targetUsers: targetUsers,
      logisticsUserIds: logisticsUserIds,
      eventType: eventType,
      fee: fee,
      hasGroups: hasGroups,
      groupsData: groupsData,
      createdAt: createdAt,
    );
  }
}
