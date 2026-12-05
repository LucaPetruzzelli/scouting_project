// lib/features/warehouse/widgets/inventory_item_card.dart

// Flutter imports:
import 'package:flutter/material.dart';

/// A card widget displaying an inventory item.
class InventoryItemCard extends StatelessWidget {
  /// Creates an [InventoryItemCard] for displaying an item.
  const InventoryItemCard({
    required this.item,
    required this.canEdit,
    super.key,
  });

  /// The inventory item data.
  final Map<String, dynamic> item;

  /// Whether the user can edit this item.
  final bool canEdit;

  @override
  Widget build(BuildContext context) {
    final name = item['name'] as String? ?? 'Nome non disponibile';
    final quantity = item['quantity'] as int? ?? 0;
    final description = item['description'] as String? ?? '';
    final status = item['status'] as String? ?? 'working';
    final isBroken = status == 'broken';
    final needsRepair = status == 'to_fix';

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: isBroken
              ? Colors.red.shade100
              : needsRepair
                  ? Colors.orange.shade100
                  : Colors.green.shade100,
          child: const Icon(Icons.inventory, color: Colors.black87),
        ),
        title: Text(name),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('$quantity pz'),
            if (description.isNotEmpty) Text(description),
            Chip(
              label: Text(
                status == 'working'
                    ? 'Lavorativo'
                    : status == 'broken'
                        ? 'Rotto'
                        : 'Riparazione',
              ),
              backgroundColor: isBroken
                  ? Colors.red.shade100
                  : needsRepair
                      ? Colors.orange.shade100
                      : Colors.green.shade100,
            ),
          ],
        ),
        trailing: canEdit
            ? PopupMenuButton<String>(
                onSelected: (value) {
                  // TODO(2025): Implementare azioni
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
    );
  }
}
