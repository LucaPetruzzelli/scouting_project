// lib/features/warehouse/repositories/warehouse_repository.dart

// Package imports:
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:scouting_app/core/services/logging_service.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Provider for the warehouse repository.
final warehouseRepositoryProvider = Provider<WarehouseRepository>(
  (ref) => WarehouseRepository(Supabase.instance.client),
);

/// Repository for managing warehouse inventory and logistics.
class WarehouseRepository {
  /// Creates a [WarehouseRepository] with the given [SupabaseClient].
  WarehouseRepository(this._supabase);

  final SupabaseClient _supabase;

  /// Retrieves all inventory items.
  Future<List<Map<String, dynamic>>> getAllItems() async {
    try {
      final response = await _supabase.from('warehouse_items').select();
      return List<Map<String, dynamic>>.from(response);
    } on Object catch (e, st) {
      LoggingService.error('Errore recupero inventario: $e', st);
      return [];
    }
  }

  /// Gets an item by its ID.
  Future<Map<String, dynamic>?> getItemById(String id) async {
    try {
      final response = await _supabase
          .from('warehouse_items')
          .select()
          .eq('id', id)
          .single();
      return Map<String, dynamic>.from(response);
    } on Object catch (e, st) {
      LoggingService.error('Errore recupero singolo elemento: $e', st);
      return null;
    }
  }

  /// Creates a new inventory item.
  Future<String?> createItem(Map<String, dynamic> data) async {
    try {
      final response =
          await _supabase.from('warehouse_items').insert(data).select();
      if (response.isNotEmpty) {
        return response.first['id'] as String?;
      }
      return null;
    } on Object catch (e, st) {
      LoggingService.error('Errore creazione elemento magazzino: $e', st);
      return null;
    }
  }

  /// Updates an existing inventory item.
  Future<bool> updateItem(String id, Map<String, dynamic> data) async {
    try {
      final response = await _supabase
          .from('warehouse_items')
          .update(data)
          .eq('id', id)
          .select();
      return response.isNotEmpty;
    } on Object catch (e, st) {
      LoggingService.error('Errore aggiornamento elemento magazzino: $e', st);
      return false;
    }
  }

  /// Deletes an inventory item.
  Future<bool> deleteItem(String id) async {
    try {
      await _supabase.from('warehouse_items').delete().eq('id', id);
      return true;
    } on Object catch (e, st) {
      LoggingService.error('Errore eliminazione elemento magazzino: $e', st);
      return false;
    }
  }

  /// Gets items by status (e.g., 'working', 'broken', 'to_fix').
  Future<List<Map<String, dynamic>>> getItemsByStatus(String status) async {
    try {
      final response =
          await _supabase.from('warehouse_items').select().eq('status', status);
      return List<Map<String, dynamic>>.from(response);
    } on Object catch (e, st) {
      LoggingService.error('Errore recupero elementi per stato: $e', st);
      return [];
    }
  }

  /// Searches items by name or description.
  Future<List<Map<String, dynamic>>> searchItems(String query) async {
    try {
      final response = await _supabase
          .from('warehouse_items')
          .select()
          .or('name.ilike.%$query%,description.ilike.%$query%');
      return List<Map<String, dynamic>>.from(response);
    } on Object catch (e, st) {
      LoggingService.error('Errore ricerca inventario: $e', st);
      return [];
    }
  }
}
