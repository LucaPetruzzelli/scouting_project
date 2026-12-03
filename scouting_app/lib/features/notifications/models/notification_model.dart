// Package imports:
import 'package:freezed_annotation/freezed_annotation.dart';

// Suppress invalid_annotation_target warnings for @Default and @JsonKey annotations.
// These annotations are valid for Freezed classes but very_good_analysis flags them.
// ignore_for_file: invalid_annotation_target

part 'notification_model.freezed.dart';
part 'notification_model.g.dart';

/// Data model for user notifications.
///
/// Represents push/in-app notifications that users can view,
/// mark as read, and delete within the app.
@freezed
class NotificationModel with _$NotificationModel {
  /// Creates a [NotificationModel] with the required notification details.
  const factory NotificationModel({
    /// Unique identifier for the notification.
    required String id,

    /// User ID who receives this notification.
    @JsonKey(name: 'user_id') required String userId,

    /// Notification title.
    required String title,

    /// Notification message body.
    required String message,

    /// Creation timestamp.
    @JsonKey(name: 'created_at') required DateTime createdAt,

    /// Whether the notification has been read.
    @Default(false) @JsonKey(name: 'is_read') bool isRead,
  }) = _NotificationModel;

  /// Creates a [NotificationModel] from a JSON map.
  factory NotificationModel.fromJson(Map<String, dynamic> json) =>
      _$NotificationModelFromJson(json);
}
