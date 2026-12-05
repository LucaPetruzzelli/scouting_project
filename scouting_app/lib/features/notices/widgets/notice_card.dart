// lib/features/notices/widgets/notice_card.dart

// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import 'package:scouting_app/features/notices/models/notice_model.dart';

/// A card widget displaying a notice/announcement.
class NoticeCard extends StatelessWidget {
  /// Creates an [NoticeCard] for displaying a notice.
  const NoticeCard({
    required this.notice,
    required this.canEdit,
    super.key,
  });

  /// The notice data.
  final Notice notice;

  /// Whether the user can edit this notice.
  final bool canEdit;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ListTile(
            leading:
                const Icon(Icons.notification_important, color: Colors.blue),
            title: Text(
              notice.title,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  notice.authorName,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Colors.grey[600],
                      ),
                ),
                const SizedBox(height: 4),
                Text(
                  _formatDate(notice.createdAt),
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Colors.grey[500],
                      ),
                ),
              ],
            ),
            trailing: canEdit
                ? PopupMenuButton<String>(
                    onSelected: (value) {
                      // TODO(4458): Implementare azioni
                    },
                    itemBuilder: (context) => [
                      const PopupMenuItem(
                        value: 'edit',
                        child: Text('Modifica'),
                      ),
                      const PopupMenuItem(
                        value: 'delete',
                        child: Text('Elimina'),
                      ),
                    ],
                  )
                : null,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text(
              notice.content,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
          if (notice.isActive == false)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Chip(
                label: const Text('Non attivo'),
                backgroundColor: Colors.grey[300],
              ),
            ),
        ],
      ),
    );
  }

  /// Formats a date for display in Italian.
  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inDays == 0) {
      // Today
      return '${date.hour}:${date.minute.toString().padLeft(2, '0')}';
    } else if (difference.inDays == 1) {
      // Yesterday
      return 'Ieri alle ${date.hour}:${date.minute.toString().padLeft(2, '0')}';
    } else if (difference.inDays < 7) {
      // This week
      const days = [
        'Lunedì',
        'Martedì',
        'Mercoledì',
        'Giovedì',
        'Venerdì',
        'Sabato',
        'Domenica',
      ];
      return '${days[date.weekday - 1]} alle ${date.hour}:${date.minute.toString().padLeft(2, '0')}';
    } else {
      // Older
      return '${date.day}/${date.month}/${date.year}';
    }
  }
}
