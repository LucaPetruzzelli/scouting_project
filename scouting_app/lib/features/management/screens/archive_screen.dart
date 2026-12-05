// lib/features/management/screens/archive_screen.dart

// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

// Project imports:
import 'package:scouting_app/features/management/models/anno_associativo.dart';
import 'package:scouting_app/features/management/providers/archive_provider.dart';

/// Screen for managing and viewing archived fiscal years.
class ArchiveScreen extends ConsumerWidget {
  /// Creates an [ArchiveScreen] for viewing fiscal years.
  const ArchiveScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final anniAsync = ref.watch(anniAssociativiProvider);
    final currentAnno = ref.watch(currentAnnoAssociativoProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Archivio Anni Associativi'),
      ),
      body: anniAsync.when(
        data: (anni) {
          if (anni.isEmpty) {
            return _buildEmptyState(context);
          }

          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: anni.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final anno = anni[index];
              final isCurrent = anno.annoInizio == currentAnno.annoInizio;
              return _buildAnnoCard(context, ref, anno, isCurrent);
            },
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
                onPressed: () => ref.invalidate(anniAssociativiProvider),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Builds the empty state widget when no fiscal years are available.
  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.archive_outlined,
              size: 80,
              color: Theme.of(context).colorScheme.outline,
            ),
            const SizedBox(height: 24),
            Text(
              "Nessun anno associativo nell'archivio",
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            Text(
              "I dati degli anni associativi appariranno qui automaticamente\nman mano che l'app viene utilizzata.",
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: Theme.of(context).colorScheme.outline,
                  ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            Text(
              "L'anno associativo va da settembre ad agosto.\nL'anno corrente è sempre visibile.",
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.outline,
                  ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  /// Builds an ano card widget for displaying a fiscal year.
  Widget _buildAnnoCard(
    BuildContext context,
    WidgetRef ref,
    AnnoAssociativo anno,
    bool isCurrent,
  ) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Card(
      elevation: isCurrent ? 2 : 1,
      color: isCurrent
          ? colorScheme.primaryContainer.withValues(alpha: 0.3)
          : null,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: isCurrent
            ? BorderSide(color: colorScheme.primary, width: 2)
            : BorderSide(
                color: colorScheme.outlineVariant.withValues(alpha: 0.5),
              ),
      ),
      child: InkWell(
        onTap: anno.hasData || isCurrent
            ? () => context.push('/management/archive/${anno.annoInizio}')
            : null,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              // Icono anno
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: isCurrent
                      ? colorScheme.primary.withValues(alpha: 0.15)
                      : anno.hasData
                          ? colorScheme.secondaryContainer
                              .withValues(alpha: 0.3)
                          : colorScheme.surfaceContainerHighest
                              .withValues(alpha: 0.5),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Center(
                  child: Icon(
                    isCurrent ? Icons.calendar_month : Icons.archive,
                    size: 28,
                    color: isCurrent
                        ? colorScheme.primary
                        : anno.hasData
                            ? colorScheme.onSecondaryContainer
                            : colorScheme.outline,
                  ),
                ),
              ),
              const SizedBox(width: 16),

              // Info anno
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            anno.displayName,
                            style: theme.textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: isCurrent
                                  ? colorScheme.primary
                                  : colorScheme.onSurface,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: 8),
                        if (isCurrent)
                          Flexible(
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: colorScheme.primary,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                'CORRENTE',
                                style: theme.textTheme.labelSmall?.copyWith(
                                  color: colorScheme.onPrimary,
                                  fontWeight: FontWeight.bold,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          )
                        else if (!anno.hasData)
                          Flexible(
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: colorScheme.surfaceContainerHighest,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                'VUOTO',
                                style: theme.textTheme.labelSmall?.copyWith(
                                  color: colorScheme.outline,
                                  fontWeight: FontWeight.w500,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${_formatDate(anno.dataInizio)} - ${_formatDate(anno.dataFine)}',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                    if (anno.hasData) ...[
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 12,
                        runSpacing: 4,
                        children: [
                          if (anno.totaleSoci > 0)
                            _buildStatChip(context, Icons.people,
                                '${anno.totaleSoci} soci',
                              ),
                          if (anno.totaleCapi > 0)
                            _buildStatChip(context, Icons.school,
                                '${anno.totaleCapi} capi',
                              ),
                          if (anno.totaleEventi > 0)
                            _buildStatChip(context, Icons.event,
                                '${anno.totaleEventi} eventi',
                              ),
                          if (anno.totaleQuoteIncassate > 0)
                            _buildStatChip(
                              context,
                              Icons.euro,
                              '€${anno.totaleQuoteIncassate} incassati',
                            ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),

              // Freccia navigazione
              if (anno.hasData || isCurrent)
                Icon(
                  Icons.chevron_right,
                  color: colorScheme.onSurfaceVariant,
                  size: 28,
                )
              else
                Icon(
                  Icons.lock_outline,
                  color: colorScheme.outline,
                  size: 28,
                ),
            ],
          ),
        ),
      ),
    );
  }

  /// Builds a stat chip widget for displaying statistics.
  Widget _buildStatChip(BuildContext context, IconData icon, String label) {
    final colorScheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: colorScheme.onSurfaceVariant),
          const SizedBox(width: 4),
          Text(
            label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                  fontWeight: FontWeight.w500,
                ),
          ),
        ],
      ),
    );
  }

  /// Formats a date for display in the Italian format (dd mm yyyy).
  String _formatDate(DateTime date) {
    const mesi = [
      'gen',
      'feb',
      'mar',
      'apr',
      'mag',
      'giu',
      'lug',
      'ago',
      'set',
      'ott',
      'nov',
      'dic',
    ];
    return '${date.day} ${mesi[date.month - 1]} ${date.year}';
  }
}
