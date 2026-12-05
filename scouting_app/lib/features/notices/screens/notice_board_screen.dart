// lib/features/notices/screens/notice_board_screen.dart

// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Project imports:
import 'package:scouting_app/features/notices/models/notice_model.dart';
import 'package:scouting_app/features/notices/providers/notice_provider.dart';
import 'package:scouting_app/features/notices/widgets/notice_card.dart';

/// Screen for the Notice Board (Bacheca Avvisi).
class NoticeBoardScreen extends ConsumerStatefulWidget {
  /// Creates a [NoticeBoardScreen] for displaying notices.
  const NoticeBoardScreen({
    required this.userBranch,
    required this.canEditPermanent,
    super.key,
  });

  /// The user's branch (branca).
  final String userBranch;

  /// Whether the user can edit permanent data.
  final bool canEditPermanent;

  @override
  ConsumerState<NoticeBoardScreen> createState() => _NoticeBoardScreenState();
}

class _NoticeBoardScreenState extends ConsumerState<NoticeBoardScreen> {
  final TextEditingController _searchController = TextEditingController();
  NoticeType? _selectedType;

  @override
  void initState() {
    super.initState();
    // Carica gli avvisi
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(noticeProvider.notifier).loadNotices();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _showAddNoticeDialog() {
    final formKey = GlobalKey<FormState>();
    final titleController = TextEditingController();
    final contentController = TextEditingController();

    showDialog<AlertDialog>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Nuovo Avviso'),
        content: Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: titleController,
                decoration: const InputDecoration(labelText: 'Titolo'),
                validator: (v) => v!.isEmpty ? 'Obbligatorio' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: contentController,
                decoration: const InputDecoration(labelText: 'Contenuto'),
                maxLines: 4,
                validator: (v) => v!.isEmpty ? 'Obbligatorio' : null,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Annulla'),
          ),
          TextButton(
            onPressed: () {
              if (formKey.currentState!.validate()) {
                ref.read(noticeProvider.notifier).createNotice(
                      title: titleController.text,
                      content: contentController.text,
                      authorId:
                          'current_user_id', // TODO(2025): Ottenere dall'autenticazione
                      authorName:
                          'Utente Corrente', // TODO(2025): Ottenere dall'autenticazione
                      branch: widget.userBranch,
                    );
                Navigator.pop(context);
              }
            },
            child: const Text('Aggiungi'),
          ),
        ],
      ),
    );
  }

  List<Notice> _filteredNotices(List<Notice> notices) {
    var filtered = notices;

    // Filtra per tipo
    if (_selectedType != null) {
      filtered = filtered.where((n) {
        // TODO(2025): Aggiungere supporto per il tipo negli avvisi
        return true;
      }).toList();
    }

    return filtered;
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(noticeProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Bacheca Avvisi'),
        actions: [
          if (widget.canEditPermanent)
            IconButton(
              icon: const Icon(Icons.add),
              onPressed: _showAddNoticeDialog,
            ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _searchController,
                    decoration: const InputDecoration(
                      hintText: 'Cerca avvisi...',
                      prefixIcon: Icon(Icons.search),
                    ),
                    onChanged: (v) =>
                        ref.read(noticeProvider.notifier).searchNotices(v),
                  ),
                ),
                const SizedBox(width: 8),
                DropdownButton<NoticeType?>(
                  value: _selectedType,
                  hint: const Text('Tipo'),
                  items: [
                    const DropdownMenuItem(
                      child: Text('Tutti'),
                    ),
                    ...NoticeType.values.map((type) {
                      return DropdownMenuItem(
                        value: type,
                        child: Text(type.displayName),
                      );
                    }),
                  ],
                  onChanged: (v) {
                    setState(() => _selectedType = v);
                  },
                ),
              ],
            ),
          ),
          Expanded(
            child: state.loading
                ? const Center(child: CircularProgressIndicator())
                : state.notices.isEmpty
                    ? const Center(
                        child: Text('Nessun avviso disponibile'),
                      )
                    : ListView.builder(
                        itemCount: _filteredNotices(state.notices).length,
                        itemBuilder: (context, index) {
                          final notice = _filteredNotices(state.notices)[index];
                          return NoticeCard(
                            notice: notice,
                            canEdit: widget.canEditPermanent,
                          );
                        },
                      ),
          ),
        ],
      ),
    );
  }
}
