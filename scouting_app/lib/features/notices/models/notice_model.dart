// lib/features/notices/models/notice_model.dart

/// Model for a notice/announcement posted by leaders.
class Notice {
  /// Creates a [Notice].
  const Notice({
    required this.id,
    required this.title,
    required this.content,
    required this.authorId,
    required this.authorName,
    required this.branch,
    required this.createdAt,
    required this.isActive,
    this.updatedAt,
  });

  /// Creates a [Notice] from a JSON map.
  factory Notice.fromJson(Map<String, dynamic> json) => Notice(
        id: json['id'] as String,
        title: json['title'] as String,
        content: json['content'] as String,
        authorId: json['author_id'] as String,
        authorName: json['author_name'] as String,
        branch: json['branch'] as String,
        createdAt: DateTime.parse(json['created_at'] as String),
        isActive: json['is_active'] as bool? ?? true,
        updatedAt: json['updated_at'] != null
            ? DateTime.parse(json['updated_at'] as String)
            : null,
      );

  /// The unique identifier for the notice.
  final String id;

  /// The title of the notice.
  final String title;

  /// The content/body of the notice.
  final String content;

  /// The ID of the author who created the notice.
  final String authorId;

  /// The name of the author.
  final String authorName;

  /// The branch (branca) this notice is associated with.
  final String branch;

  /// When the notice was created.
  final DateTime createdAt;

  /// When the notice was last updated.
  final DateTime? updatedAt;

  /// Whether the notice is currently active.
  final bool isActive;

  /// Converts this [Notice] to a JSON map.
  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'content': content,
        'author_id': authorId,
        'author_name': authorName,
        'branch': branch,
        'created_at': createdAt.toIso8601String(),
        'updated_at': updatedAt?.toIso8601String(),
        'is_active': isActive,
      };
}

/// Enum for notice types/categories.
enum NoticeType {
  /// Material-related notices (equipment, supplies, tools).
  material,

  /// General notices (announcements, updates).
  general,

  /// Activity-related notices (events, outings, camps).
  activity,
}

/// Extension for [NoticeType] to provide display names.
extension NoticeTypeExtension on NoticeType {
  /// Returns the Italian display name for the notice type.
  String get displayName {
    switch (this) {
      case NoticeType.material:
        return 'Materiale';
      case NoticeType.general:
        return 'Generale';
      case NoticeType.activity:
        return 'Attività';
    }
  }
}
