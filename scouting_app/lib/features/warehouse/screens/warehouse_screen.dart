// lib/features/warehouse/screens/warehouse_screen.dart

// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Project imports:
import 'package:scouting_app/features/warehouse/providers/warehouse_provider.dart';
import 'package:scouting_app/features/warehouse/widgets/inventory_item_card.dart';

/// Screen for managing warehouse data and reports.
class WarehouseScreen extends ConsumerStatefulWidget {
  /// Creates a [WarehouseScreen] for warehouse management.
  const WarehouseScreen({
    required this.userBranca,
    required this.canEditPermanent,
    required this.hasTemporaryLogisticsAccess,
    super.key,
  });

  /// The user's branca (local group).
  final String userBranca;

  /// Whether the user can edit permanent data.
  final bool canEditPermanent;

  /// Whether the user has temporary logistics access.
  final bool hasTemporaryLogisticsAccess;

  @override
  ConsumerState<WarehouseScreen> createState() => _WarehouseScreenState();
}

class _WarehouseScreenState extends ConsumerState<WarehouseScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedStatus = 'all';

  @override
  void initState() {
    super.initState();
    // Carica gli elementi solo se l'utente ha i permessi
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (widget.canEditPermanent || widget.hasTemporaryLogisticsAccess) {
        ref.read(warehouseProvider.notifier).loadItems();
      }
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _showAddItemDialog() {
    final formKey = GlobalKey<FormState>();
    final nameController = TextEditingController();
    final quantityController = TextEditingController();
    final descriptionController = TextEditingController();
    final statusController = TextEditingController(text: 'working');

    showDialog<AlertDialog>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Aggiungi Elemento'),
        content: Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: nameController,
                decoration: const InputDecoration(labelText: 'Nome'),
                validator: (v) => v!.isEmpty ? 'Obbligatorio' : null,
              ),
              TextFormField(
                controller: quantityController,
                decoration: const InputDecoration(labelText: 'Quantità'),
                keyboardType: TextInputType.number,
                validator: (v) => v!.isEmpty ? 'Obbligatorio' : null,
              ),
              TextFormField(
                controller: descriptionController,
                decoration: const InputDecoration(labelText: 'Descrizione'),
              ),
              TextFormField(
                controller: statusController,
                decoration: const InputDecoration(
                  labelText: 'Stato (working/broken/to_fix)',
                ),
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
                ref.read(warehouseProvider.notifier).createItem({
                  'name': nameController.text,
                  'quantity': int.parse(quantityController.text),
                  'description': descriptionController.text,
                  'status': statusController.text,
                  'branch': widget.userBranca,
                });
                Navigator.pop(context);
              }
            },
            child: const Text('Aggiungi'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(warehouseProvider);

    if (!widget.canEditPermanent && !widget.hasTemporaryLogisticsAccess) {
      return const Scaffold(
        body: Center(child: Text('Accesso negato')),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Magazzino'),
        actions: [
          if (widget.canEditPermanent)
            IconButton(
              icon: const Icon(Icons.add),
              onPressed: _showAddItemDialog,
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
                      hintText: 'Cerca...',
                      prefixIcon: Icon(Icons.search),
                    ),
                    onChanged: (v) =>
                        ref.read(warehouseProvider.notifier).searchItems(v),
                  ),
                ),
                const SizedBox(width: 8),
                DropdownButton<String>(
                  value: _selectedStatus,
                  items: const [
                    DropdownMenuItem(value: 'all', child: Text('Tutti')),
                    DropdownMenuItem(
                        value: 'working',
                        child: Text('Lavorativo'),
                      ),
                    DropdownMenuItem(value: 'broken', child: Text('Rotto')),
                    DropdownMenuItem(
                        value: 'to_fix',
                        child: Text('Riparazione'),
                      ),
                  ],
                  onChanged: (v) {
                    if (v != null) {
                      setState(() => _selectedStatus = v);
                      if (v == 'all') {
                        ref.read(warehouseProvider.notifier).loadItems();
                      } else {
                        // TODO(2025): Implementare filtro per stato
                      }
                    }
                  },
                ),
              ],
            ),
          ),
          Expanded(
            child: state.loading
                ? const Center(child: CircularProgressIndicator())
                : ListView.builder(
                    itemCount: state.items.length,
                    itemBuilder: (context, index) {
                      final item = state.items[index];
                      return InventoryItemCard(
                        item: item,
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
