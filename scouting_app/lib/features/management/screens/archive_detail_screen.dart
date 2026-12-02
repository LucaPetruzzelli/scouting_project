// lib/features/management/screens/archive_detail_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../providers/archive_provider.dart';

class ArchiveDetailScreen extends ConsumerWidget {
  final int annoInizio;

  const ArchiveDetailScreen({super.key, required this.annoInizio});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final detailsAsync = ref.watch(annoAssociativoDetailsProvider(annoInizio));
    final displayName = 'A.A. $annoInizio-${annoInizio + 1}';

    return Scaffold(
      appBar: AppBar(
        title: Text(displayName),
      ),
      body: detailsAsync.when(
        data: (details) {
          return CustomScrollView(
            slivers: [
              // Header con info generali
              SliverToBoxAdapter(
                child: _buildHeader(context, details),
              ),
              // Sezione Soci
              if ((details['profili'] as List).isNotEmpty)
                _buildSection(context, 'Soci e Capi', _buildSociList(context, ref, details)),
              // Sezione Eventi
              if ((details['eventi'] as List).isNotEmpty)
                _buildSection(context, 'Eventi', _buildEventiList(context, details)),
              // Sezione Pagamenti
              if ((details['pagamenti'] as List).isNotEmpty)
                _buildSection(context, 'Pagamenti Quote', _buildPagamentiList(context, details)),
              // Sezione Censimenti
              if ((details['censimenti'] as List).isNotEmpty)
                _buildSection(context, 'Censimenti', _buildCensimentiList(context, details)),
              // Empty state se non c'è nulla
              if ((details['profili'] as List).isEmpty &&
                  (details['eventi'] as List).isEmpty &&
                  (details['pagamenti'] as List).isEmpty &&
                  (details['censimenti'] as List).isEmpty)
                SliverFillRemaining(
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.inbox_outlined,
                          size: 64,
                          color: Theme.of(context).colorScheme.outline,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Nessun dato per questo anno associativo',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                color: Theme.of(context).colorScheme.onSurfaceVariant,
                              ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'I dati appariranno qui automaticamente\nman mano che l\'app viene utilizzata.',
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                color: Theme.of(context).colorScheme.outline,
                              ),
                        ),
                      ],
                    ),
                  ),
                ),
              const SliverToBoxAdapter(child: SizedBox(height: 100)),
            ],
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, size: 64, color: Colors.red),
              const SizedBox(height: 16),
              Text('Errore nel caricamento: $e'),
              const SizedBox(height: 16),
              ElevatedButton.icon(
                icon: const Icon(Icons.refresh),
                label: const Text('Riprova'),
                onPressed: () => ref.invalidate(annoAssociativoDetailsProvider(annoInizio)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, Map<String, dynamic> details) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final dataInizio = details['dataInizio'] as DateTime;
    final dataFine = details['dataFine'] as DateTime;
    const mesi = [
      'gennaio', 'febbraio', 'marzo', 'aprile', 'maggio', 'giugno',
      'luglio', 'agosto', 'settembre', 'ottobre', 'novembre', 'dicembre'
    ];

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: colorScheme.primaryContainer.withValues(alpha: 0.3),
        border: Border(
          bottom: BorderSide(
            color: colorScheme.outlineVariant.withValues(alpha: 0.5),
          ),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Periodo',
            style: theme.textTheme.labelLarge?.copyWith(
              color: colorScheme.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '${dataInizio.day} ${mesi[dataInizio.month - 1]} ${dataInizio.year} - '
            '${dataFine.day} ${mesi[dataFine.month - 1]} ${dataFine.year}',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _buildStatCard(
                  context,
                  'Totale Soci',
                  '${details['totaleSoci'] ?? 0}',
                  Icons.people,
                  colorScheme.primary,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildStatCard(
                  context,
                  'Totale Capi',
                  '${details['totaleCapi'] ?? 0}',
                  Icons.school,
                  colorScheme.secondary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildStatCard(
                  context,
                  'Eventi',
                  '${details['totaleEventi'] ?? 0}',
                  Icons.event,
                  colorScheme.tertiary,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildStatCard(
                  context,
                  'Incassato',
                  '€${(details['totaleIncassato'] ?? 0.0).toStringAsFixed(2)}',
                  Icons.euro,
                  Colors.green,
                ),
              ),
            ],
          ),
          if ((details['totaleCensimenti'] ?? 0) > 0) ...[
            const SizedBox(height: 12),
            _buildStatCard(
              context,
              'Censimenti',
              'Totale: ${details['totaleCensimenti']} | Approvati: ${details['censimentiApprovati']} | In attesa: ${details['censimentiInAttesa']} | Rifiutati: ${details['censimentiRifiutati']}',
              Icons.assignment,
              colorScheme.primary,
              fullWidth: true,
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildStatCard(
    BuildContext context,
    String label,
    String value,
    IconData icon,
    Color color, {
    bool fullWidth = false,
  }) {
    final theme = Theme.of(context);
    return Container(
      width: fullWidth ? double.infinity : null,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Row(
        mainAxisSize: fullWidth ? MainAxisSize.max : MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  label,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                  overflow: TextOverflow.ellipsis,
                  maxLines: fullWidth ? 2 : 1,
                  softWrap: fullWidth,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSection(BuildContext context, String title, Widget child) {
    final theme = Theme.of(context);
    return SliverToBoxAdapter(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 24, 16, 12),
            child: Text(
              title,
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: theme.colorScheme.primary,
              ),
            ),
          ),
          child,
        ],
      ),
    );
  }

  Widget _buildSociList(BuildContext context, WidgetRef ref, Map<String, dynamic> details) {
    final perBranch = details['perBranch'] as Map<String, List<dynamic>>;

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: perBranch.length,
      itemBuilder: (context, index) {
        final branch = perBranch.keys.elementAt(index);
        final soci = perBranch[branch]!;

        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ExpansionTile(
            leading: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                getBranchIcon(branch),
                color: Theme.of(context).colorScheme.onPrimaryContainer,
              ),
            ),
            title: Text(
              branch,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            subtitle: Text('${soci.length} soci'),
            children: soci.map((s) => _buildSocioTile(context, ref, s)).toList(),
          ),
        );
      },
    );
  }

  Widget _buildSocioTile(BuildContext context, WidgetRef ref, Map<String, dynamic> socio) {
    final role = socio['role'] as String? ?? 'socio';
    final isCapo = role == 'capo' || role == 'capo gruppo';
    final profileId = socio['id'] as String?;

    return ListTile(
      dense: true,
      leading: CircleAvatar(
        backgroundColor: isCapo
            ? Theme.of(context).colorScheme.secondaryContainer
            : Theme.of(context).colorScheme.primaryContainer,
        child: Text(
          '${socio['nome']?[0] ?? ''}${socio['cognome']?[0] ?? ''}'.toUpperCase(),
          style: TextStyle(
            color: isCapo
                ? Theme.of(context).colorScheme.onSecondaryContainer
                : Theme.of(context).colorScheme.onPrimaryContainer,
            fontWeight: FontWeight.bold,
            fontSize: 12,
          ),
        ),
      ),
      title: Text(
        '${socio['nome'] ?? ''} ${socio['cognome'] ?? ''}',
        style: const TextStyle(fontWeight: FontWeight.w500),
      ),
      subtitle: Text(
        role.toUpperCase(),
        style: TextStyle(
          fontSize: 11,
          color: isCapo
              ? Theme.of(context).colorScheme.secondary
              : Theme.of(context).colorScheme.onSurfaceVariant,
          fontWeight: FontWeight.w600,
        ),
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (isCapo)
            Icon(
              Icons.star,
              size: 16,
              color: Theme.of(context).colorScheme.secondary,
            ),
          if (profileId != null)
            Icon(
              Icons.chevron_right,
              size: 20,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
        ],
      ),
      onTap: profileId != null
          ? () => context.push('/management/archive/$annoInizio/socio/$profileId')
          : null,
    );
  }

  Widget _buildEventiList(BuildContext context, Map<String, dynamic> details) {
    final eventi = details['eventi'] as List;

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: eventi.length,
      itemBuilder: (context, index) {
        final e = eventi[index];
        final dateStr = e['date'] as String?;
        DateTime? date;
        if (dateStr != null) {
          date = DateTime.tryParse(dateStr);
        }

        return Card(
          margin: const EdgeInsets.only(bottom: 8),
          child: ListTile(
            leading: Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.tertiaryContainer,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                Icons.event,
                color: Theme.of(context).colorScheme.onTertiaryContainer,
              ),
            ),
            title: Text(
              e['title'] ?? 'Senza titolo',
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (date != null)
                  Text(
                    '${date.day}/${date.month}/${date.year}',
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                if (e['branch'] != null)
                  Text(
                    'Branca: ${e['branch']}',
                    style: TextStyle(
                      fontSize: 12,
                      color: Theme.of(context).colorScheme.outline,
                    ),
                  ),
              ],
            ),
            trailing: Text(
              e['type'] ?? '',
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: Theme.of(context).colorScheme.primary,
                    fontWeight: FontWeight.w600,
                  ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildPagamentiList(BuildContext context, Map<String, dynamic> details) {
    final pagamenti = details['pagamenti'] as List;

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: pagamenti.length,
      itemBuilder: (context, index) {
        final p = pagamenti[index];
        final profile = p['profiles'] as Map<String, dynamic>?;
        final paidAtStr = p['paid_at'] as String?;
        DateTime? paidAt;
        if (paidAtStr != null) {
          paidAt = DateTime.tryParse(paidAtStr);
        }

        return Card(
          margin: const EdgeInsets.only(bottom: 8),
          child: ListTile(
            leading: Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: Colors.green.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.euro, color: Colors.green),
            ),
            title: Text(
              profile != null
                  ? '${profile['nome']} ${profile['cognome']}'
                  : 'Utente sconosciuto',
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (paidAt != null)
                  Text(
                    'Pagato il ${paidAt.day}/${paidAt.month}/${paidAt.year}',
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
              ],
            ),
            trailing: Text(
              '€${(p['amount'] as num).toStringAsFixed(2)}',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildCensimentiList(BuildContext context, Map<String, dynamic> details) {
    final censimenti = details['censimenti'] as List;

    Color getStatusColor(String status) {
      switch (status) {
        case 'approved':
          return Colors.green;
        case 'pending':
          return Colors.orange;
        case 'rejected':
          return Colors.red;
        default:
          return Theme.of(context).colorScheme.outline;
      }
    }

    String getStatusLabel(String status) {
      switch (status) {
        case 'approved':
          return 'Approvato';
        case 'pending':
          return 'In attesa';
        case 'rejected':
          return 'Rifiutato';
        default:
          return status;
      }
    }

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: censimenti.length,
      itemBuilder: (context, index) {
        final c = censimenti[index];
        final profile = c['profiles'] as Map<String, dynamic>?;
        final status = c['status'] as String? ?? 'pending';
        final createdAtStr = c['created_at'] as String?;
        DateTime? createdAt;
        if (createdAtStr != null) {
          createdAt = DateTime.tryParse(createdAtStr);
        }

        return Card(
          margin: const EdgeInsets.only(bottom: 8),
          child: ListTile(
            leading: Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: getStatusColor(status).withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                Icons.assignment,
                color: getStatusColor(status),
              ),
            ),
            title: Text(
              profile != null
                  ? '${profile['nome']} ${profile['cognome']}'
                  : 'Utente sconosciuto',
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Tipo: ${c['document_type'] ?? 'N/D'}'),
                if (createdAt != null)
                  Text(
                    'Inviato il ${createdAt.day}/${createdAt.month}/${createdAt.year}',
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
              ],
            ),
            trailing: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: getStatusColor(status).withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: getStatusColor(status).withValues(alpha: 0.5)),
              ),
              child: Text(
                getStatusLabel(status),
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: getStatusColor(status),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  IconData getBranchIcon(String branch) {
    switch (branch.toLowerCase()) {
      case 'lupetti':
      case 'lc':
        return Icons.eco;
      case 'reparto':
      case 'e/g':
        return Icons.hiking;
      case 'noviziato':
      case 'clan':
      case 'r/s':
        return Icons.groups;
      case 'capi':
        return Icons.school;
      default:
        return Icons.people;
    }
  }
}