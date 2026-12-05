// lib/features/management/screens/archive_detail_screen.dart

// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Project imports:
import 'package:scouting_app/features/management/providers/archive_provider.dart';

/// Screen displaying detailed statistics for a specific fiscal year.
class ArchiveDetailScreen extends ConsumerWidget {
  /// Creates an [ArchiveDetailScreen] for the specified fiscal year.
  const ArchiveDetailScreen({required this.annoInizio, super.key});

  /// The starting year of the fiscal year (e.g., 2025 for A.A. 2025-2026).
  final int annoInizio;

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
          final profili = details['profili'] as List<dynamic>;
          final eventi = details['eventi'] as List<dynamic>;
          final pagamenti = details['pagamenti'] as List<dynamic>;
          final censimenti = details['censimenti'] as List<dynamic>;

          return CustomScrollView(
            slivers: [
              // Header con info generali
              SliverToBoxAdapter(
                child: _buildHeader(
                  context,
                  profili.length,
                  eventi.length,
                  pagamenti.length,
                ),
              ),
              // Sezione Soci
              if (profili.isNotEmpty)
                _buildSection(
                  context,
                  'Soci e Capi',
                  _buildSociList(context, profili),
                ),
              // Sezione Eventi
              if (eventi.isNotEmpty)
                _buildSection(
                    context,
                    'Eventi',
                    _buildEventiList(context, eventi),
                  ),
              // Sezione Pagamenti
              if (pagamenti.isNotEmpty)
                _buildSection(
                  context,
                  'Pagamenti Quote',
                  _buildPagamentiList(context, pagamenti),
                ),
              // Sezione Censimenti
              if (censimenti.isNotEmpty)
                _buildSection(
                  context,
                  'Censimenti',
                  _buildCensimentiList(context, censimenti),
                ),
              // Empty state se non c'è nulla
              if (profili.isEmpty &&
                  eventi.isEmpty &&
                  pagamenti.isEmpty &&
                  censimenti.isEmpty)
                const SliverFillRemaining(
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        Icon(Icons.info_outline, size: 64, color: Colors.grey),
                        SizedBox(height: 16),
                        Text(
                            'Nessun dato disponibile per questo arco temporale',
                          ),
                      ],
                    ),
                  ),
                ),
            ],
          );
        },
        loading: () => const SliverFillRemaining(
          child: Center(child: CircularProgressIndicator()),
        ),
        error: (error, stack) => SliverFillRemaining(
          child: Center(child: Text('Errore nel caricamento: $error')),
        ),
      ),
    );
  }

  /// Builds the header widget with summary statistics.
  Widget _buildHeader(
    BuildContext context,
    int sociCount,
    int eventiCount,
    int pagamentiCount,
  ) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Statistiche',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildStatCard(
                context,
                title: 'Soci',
                count: sociCount,
                icon: Icons.group,
              ),
              _buildStatCard(
                context,
                title: 'Eventi',
                count: eventiCount,
                icon: Icons.event,
              ),
              _buildStatCard(
                context,
                title: 'Pagamenti',
                count: pagamentiCount,
                icon: Icons.payments,
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// Builds a stat card widget for displaying a statistic.
  Widget _buildStatCard(
    BuildContext context, {
    required String title,
    required int count,
    required IconData icon,
  }) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Icon(icon, size: 32, color: Theme.of(context).primaryColor),
            const SizedBox(height: 8),
            Text('$count'),
            const SizedBox(height: 4),
            Text(title),
          ],
        ),
      ),
    );
  }

  /// Builds a section widget with a title and body.
  Widget _buildSection(BuildContext context, String title, Widget body) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            body,
          ],
        ),
      ),
    );
  }

  /// Builds a horizontal list of soci profiles.
  Widget _buildSociList(BuildContext context, List<dynamic> profili) {
    return SizedBox(
      height: 200,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: profili.length,
        itemBuilder: (context, index) {
          final profilo = profili[index] as Map<String, dynamic>;
          final nome = (profilo['nome'] as String?) ?? '';
          final cognome = (profilo['cognome'] as String?) ?? '';
          final ruolo = (profilo['ruolo'] as String?) ?? '';
          return Card(
            margin: const EdgeInsets.only(right: 16),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.person, size: 40),
                  const SizedBox(height: 8),
                  Text('$nome $cognome', textAlign: TextAlign.center),
                  Text(ruolo, style: Theme.of(context).textTheme.bodySmall),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  /// Builds a horizontal list of event icons.
  Widget _buildEventiList(BuildContext context, List<dynamic> eventi) {
    return SizedBox(
      height: 150,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: eventi.length,
        itemBuilder: (context, index) {
          return const Card(
            margin: EdgeInsets.only(right: 16),
            child: Padding(
              padding: EdgeInsets.all(8),
              child: Icon(Icons.event, size: 40),
            ),
          );
        },
      ),
    );
  }

  /// Builds a horizontal list of payment icons.
  Widget _buildPagamentiList(BuildContext context, List<dynamic> pagamenti) {
    return SizedBox(
      height: 150,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: pagamenti.length,
        itemBuilder: (context, index) {
          return const Card(
            margin: EdgeInsets.only(right: 16),
            child: Padding(
              padding: EdgeInsets.all(8),
              child: Icon(Icons.payments, size: 40),
            ),
          );
        },
      ),
    );
  }

  /// Builds a horizontal list of censimenti icons.
  Widget _buildCensimentiList(BuildContext context, List<dynamic> censimenti) {
    return SizedBox(
      height: 150,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: censimenti.length,
        itemBuilder: (context, index) {
          return const Card(
            margin: EdgeInsets.only(right: 16),
            child: Padding(
              padding: EdgeInsets.all(8),
              child: Icon(Icons.list, size: 40),
            ),
          );
        },
      ),
    );
  }
}
