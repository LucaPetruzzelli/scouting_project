// lib/features/warehouse/providers/warehouse_provider.dart

// Package imports:
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:scouting_app/features/warehouse/repositories/warehouse_repository.dart';

/// State notifier for warehouse operations.
class WarehouseNotifier extends StateNotifier<WarehouseState> {
  /// Creates a [WarehouseNotifier] with the given [WarehouseRepository].
  WarehouseNotifier(this._repository) : super(const WarehouseState.initial());

  final WarehouseRepository _repository;

  /// Loads all inventory items.
  Future<void> loadItems() async {
    state = state.copyWith(loading: true);
    try {
      final items = await _repository.getAllItems();
      state = state.copyWith(items: items, loading: false);
    } on Object catch (e) {
      state = state.copyWith(error: e.toString(), loading: false);
    }
  }

  /// Searches items by query.
  Future<void> searchItems(String query) async {
    if (query.isEmpty) {
      await loadItems();
      return;
    }
    state = state.copyWith(loading: true);
    try {
      final items = await _repository.searchItems(query);
      state = state.copyWith(items: items, loading: false);
    } on Object catch (e) {
      state = state.copyWith(error: e.toString(), loading: false);
    }
  }

  /// Creates a new inventory item.
  Future<void> createItem(Map<String, dynamic> data) async {
    state = state.copyWith(loading: true);
    try {
      final id = await _repository.createItem(data);
      if (id != null) {
        await loadItems();
      } else {
        state = state.copyWith(error: 'Errore nella creazione', loading: false);
      }
    } on Object catch (e) {
      state = state.copyWith(error: e.toString(), loading: false);
    }
  }

  /// Updates an existing item.
  Future<void> updateItem(String id, Map<String, dynamic> data) async {
    state = state.copyWith(loading: true);
    try {
      final success = await _repository.updateItem(id, data);
      if (success) {
        await loadItems();
      } else {
        state = state.copyWith(error: "Errore nell'aggiornamento", loading: false);
      }
    } on Object catch (e) {
      state = state.copyWith(error: e.toString(), loading: false);
    }
  }

  /// Deletes an item.
  Future<void> deleteItem(String id) async {
    state = state.copyWith(loading: true);
    try {
      await _repository.deleteItem(id);
      await loadItems();
    } on Object catch (e) {
      state = state.copyWith(error: e.toString(), loading: false);
    }
  }
}

/// State class for warehouse operations.
class WarehouseState {
  /// Creates a [WarehouseState].
  const WarehouseState._({
    required this.items,
    required this.loading,
    required this.error,
  });

  /// Initial state with no items.
  const WarehouseState.initial()
      : items = const [],
        loading = false,
        error = null;

  /// The list of inventory items.
  final List<Map<String, dynamic>> items;

  /// Whether a request is in progress.
  final bool loading;

  /// Error message if an operation failed.
  final String? error;

  /// Creates a copy of this state with the given fields replaced.
  WarehouseState copyWith({
    List<Map<String, dynamic>>? items,
    bool? loading,
    String? error,
  }) {
    return WarehouseState._(
      items: items ?? this.items,
      loading: loading ?? this.loading,
      error: error,
    );
  }
}

/// Provider for warehouse state.
final warehouseProvider =
    StateNotifierProvider<WarehouseNotifier, WarehouseState>((ref) {
  final repository = ref.watch(warehouseRepositoryProvider);
  return WarehouseNotifier(repository);
});
