// lib/features/notices/providers/notice_provider.dart

// Package imports:
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:scouting_app/features/notices/models/notice_model.dart';
import 'package:scouting_app/features/notices/repositories/notice_repository.dart';

/// State notifier for notice operations.
class NoticeNotifier extends StateNotifier<NoticeState> {
  /// Creates a [NoticeNotifier] with the given [NoticeRepository].
  NoticeNotifier(this._repository) : super(const NoticeState.initial());

  final NoticeRepository _repository;

  /// Loads all active notices.
  Future<void> loadNotices() async {
    state = state.copyWith(loading: true);
    try {
      final notices = await _repository.getAllNotices();
      state = state.copyWith(notices: notices, loading: false);
    } on Object catch (e) {
      state = state.copyWith(error: e.toString(), loading: false);
    }
  }

  /// Loads notices for a specific branch.
  Future<void> loadBranchNotices(String branch) async {
    state = state.copyWith(loading: true, selectedBranch: branch);
    try {
      final notices = await _repository.getNoticesByBranch(branch);
      state = state.copyWith(notices: notices, loading: false);
    } on Object catch (e) {
      state = state.copyWith(error: e.toString(), loading: false);
    }
  }

  /// Loads public notices.
  Future<void> loadPublicNotices() async {
    state = state.copyWith(loading: true);
    try {
      final notices = await _repository.getPublicNotices();
      // Combine public notices with branch-specific notices
      final allNotices = [...state.notices];
      final hasDuplicates =
          allNotices.any((n) => notices.any((p) => p.id == n.id));
      if (!hasDuplicates) {
        state = state
            .copyWith(notices: [...notices, ...allNotices], loading: false);
      } else {
        state = state.copyWith(notices: notices, loading: false);
      }
    } on Object catch (e) {
      state = state.copyWith(error: e.toString(), loading: false);
    }
  }

  /// Searches notices by query.
  Future<void> searchNotices(String query) async {
    if (query.isEmpty) {
      await loadNotices();
      return;
    }
    state = state.copyWith(loading: true);
    try {
      final notices = await _repository.searchNotices(query);
      state = state.copyWith(notices: notices, loading: false);
    } on Object catch (e) {
      state = state.copyWith(error: e.toString(), loading: false);
    }
  }

  /// Creates a new notice.
  Future<bool> createNotice({
    required String title,
    required String content,
    required String authorId,
    required String authorName,
    required String branch,
    bool isPublic = false,
    NoticeType? type,
  }) async {
    state = state.copyWith(loading: true);
    try {
      final id = await _repository.createNotice(
        title: title,
        content: content,
        authorId: authorId,
        authorName: authorName,
        branch: branch,
        isPublic: isPublic,
        type: type,
      );
      if (id != null) {
        await loadNotices();
        return true;
      }
      state = state.copyWith(error: 'Errore nella creazione', loading: false);
      return false;
    } on Object catch (e) {
      state = state.copyWith(error: e.toString(), loading: false);
      return false;
    }
  }

  /// Updates an existing notice.
  Future<bool> updateNotice(String id, Map<String, dynamic> data) async {
    state = state.copyWith(loading: true);
    try {
      final success = await _repository.updateNotice(id, data);
      if (success) {
        await loadNotices();
        return true;
      }
      state =
          state.copyWith(error: "Errore nell'aggiornamento", loading: false);
      return false;
    } on Object catch (e) {
      state = state.copyWith(error: e.toString(), loading: false);
      return false;
    }
  }

  /// Deletes a notice.
  Future<void> deleteNotice(String id) async {
    state = state.copyWith(loading: true);
    try {
      await _repository.deleteNotice(id);
      await loadNotices();
    } on Object catch (e) {
      state = state.copyWith(error: e.toString(), loading: false);
    }
  }

  /// Sets the selected notice type filter.
  void setNoticeTypeFilter(NoticeType? type) {
    state = state.copyWith(selectedType: type);
  }
}

/// State class for notice operations.
class NoticeState {
  /// Creates a [NoticeState].
  const NoticeState._({
    required this.notices,
    required this.loading,
    required this.error,
    this.selectedBranch,
    this.selectedType,
  });

  /// Initial state with no notices.
  const NoticeState.initial()
      : notices = const [],
        loading = false,
        error = null,
        selectedBranch = null,
        selectedType = null;

  /// The list of notices.
  final List<Notice> notices;

  /// Whether a request is in progress.
  final bool loading;

  /// Error message if an operation failed.
  final String? error;

  /// The selected branch filter.
  final String? selectedBranch;

  /// The selected notice type filter.
  final NoticeType? selectedType;

  /// Creates a copy of this state with the given fields replaced.
  NoticeState copyWith({
    List<Notice>? notices,
    bool? loading,
    String? error,
    String? selectedBranch,
    NoticeType? selectedType,
  }) {
    return NoticeState._(
      notices: notices ?? this.notices,
      loading: loading ?? this.loading,
      error: error,
      selectedBranch: selectedBranch ?? this.selectedBranch,
      selectedType: selectedType ?? this.selectedType,
    );
  }
}

/// Provider for notice state.
final noticeProvider =
    StateNotifierProvider<NoticeNotifier, NoticeState>((ref) {
  final repository = ref.watch(noticeRepositoryProvider);
  return NoticeNotifier(repository);
});
