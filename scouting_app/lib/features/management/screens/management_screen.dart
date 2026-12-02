import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../features/auth/providers/auth_provider.dart';

class ManagementScreen extends ConsumerWidget {
  const ManagementScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(authProvider).profile;
    final role = profile?['role'] ?? 'socio';
    final isCapo = role == 'capo' || role == 'capo gruppo';
    final isCreator = profile?['is_creator'] == true;

    // Solo capi e creatori possono accedere
    if (!isCapo && !isCreator) {
      return Scaffold(
        appBar: AppBar(title: const Text('Gestione')),
        body: const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.lock_outline, size: 64, color: Colors.grey),
              SizedBox(height: 16),
              Text(
                'Accesso riservato ai capi',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
              ),
              SizedBox(height: 8),
              Text(
                'Questa sezione è disponibile solo per i capi unità.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Gestione'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => ref.invalidate(authProvider),
            tooltip: 'Aggiorna profilo',
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Sezione Utenti e Censimenti
          _buildSectionHeader(context, 'Utenti e Censimenti', Icons.people),
          _buildManagementTile(
            context,
            icon: Icons.how_to_reg,
            title: 'Validazione Censimenti',
            subtitle: 'Approva o rifiuta le richieste di iscrizione',
            onTap: () => context.push('/admin/pending'),
          ),
          _buildManagementTile(
            context,
            icon: Icons.group_add,
            title: 'Gestione Utenti',
            subtitle: 'Aggiungi, modifica o rimuovi membri del gruppo',
            onTap: () => context.push('/admin/users'),
          ),

          const SizedBox(height: 24),

          // Sezione Eventi e Logistica
          _buildSectionHeader(context, 'Eventi e Logistica', Icons.event),
          _buildManagementTile(
            context,
            icon: Icons.calendar_today,
            title: 'Gestione Eventi',
            subtitle: 'Crea, modifica ed elimina eventi del calendario',
            onTap: () => context.push('/events'),
          ),
          _buildManagementTile(
            context,
            icon: Icons.local_shipping,
            title: 'Logistica Eventi',
            subtitle: 'Gestisci i membri addetti alla logistica per evento',
            onTap: () => context.push('/events'),
          ),

          const SizedBox(height: 24),

          // Sezione Quote e Pagamenti
          _buildSectionHeader(context, 'Quote e Pagamenti', Icons.euro),
          _buildManagementTile(
            context,
            icon: Icons.payments,
            title: 'Gestione Quote',
            subtitle: 'Monitora e registra i pagamenti delle quote evento',
            onTap: () => context.push('/events'),
          ),

          const SizedBox(height: 24),

          // Sezione Magazzino
          _buildSectionHeader(context, 'Magazzino', Icons.inventory),
          _buildManagementTile(
            context,
            icon: Icons.inventory_2,
            title: 'Gestione Magazzino',
            subtitle: 'Inventario materiali e attrezzature del gruppo',
            onTap: () => context.push('/warehouse', extra: profile),
          ),

          const SizedBox(height: 24),

          // Sezione Censimento (solo capo gruppo)
          if (role == 'capo gruppo') ...[
            _buildSectionHeader(context, 'Censimento Annuale', Icons.assignment),
            _buildManagementTile(
              context,
              icon: Icons.assignment_turned_in,
              title: 'Censimento Annuale',
              subtitle: 'Gestisci il censimento annuale del gruppo',
              onTap: () => context.push('/profile/censimento'),
            ),
            const SizedBox(height: 24),
          ],

          // Sezione Archivio
          _buildSectionHeader(context, 'Archivio', Icons.archive),
          _buildManagementTile(
            context,
            icon: Icons.archive_outlined,
            title: 'Archivio Anni Associativi',
            subtitle: 'Visualizza tutti gli A.A. precedenti con dati completi',
            onTap: () => context.push('/management/archive'),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12, left: 4),
      child: Row(
        children: [
          Icon(icon, size: 20, color: Theme.of(context).colorScheme.primary),
          const SizedBox(width: 8),
          Text(
            title,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.primary,
                ),
          ),
        ],
      ),
    );
  }

  Widget _buildManagementTile(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: Theme.of(context).colorScheme.primary),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text(subtitle, style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant)),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}