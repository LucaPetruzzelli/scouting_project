// lib/features/management/screens/socio_archive_detail_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../providers/archive_provider.dart';

class SocioArchiveDetailScreen extends ConsumerWidget {
  final int annoInizio;
  final String profileId;

  const SocioArchiveDetailScreen({
    super.key,
    required this.annoInizio,
    required this.profileId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final detailsAsync = ref.watch(socioArchiveDetailProvider((annoInizio: annoInizio, profileId: profileId)));
    final displayName = 'A.A. $annoInizio-${annoInizio + 1}';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dettaglio Socio'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
      ),
      body: detailsAsync.when(
        data: (details) {
          if (details == null) {
            return _buildErrorState(context, ref, 'Socio non trovato');
          }

          final profile = details['profile'] as Map<String, dynamic>?;
          final parents = details['parents'] as List? ?? [];
          final censimenti = details['censimenti'] as List? ?? [];
          final campetti = details['campetti'] as List? ?? [];

          if (profile == null) {
            return _buildErrorState(context, ref, 'Dati profilo non disponibili');
          }

          // Determina il ruolo e la branca per decidere come mostrare i campetti
          final role = profile['role'] as String? ?? 'socio';
          final branch = (profile['branch'] as String? ?? '').toLowerCase();
          final isCapo = role == 'capo' || role == 'capo gruppo';
          final isBranco = branch == 'lupetti' || branch == 'lc';

          // Separa i campetti in base al tipo
          final specialitaCompetenze = campetti.where((c) {
            final tipo = (c['tipo'] as String? ?? '').toLowerCase();
            return tipo.contains('specialit') || tipo.contains('competenza');
          }).toList();

          final eventiPartecipazione = campetti.where((c) {
            final tipo = (c['tipo'] as String? ?? '').toLowerCase();
            return tipo.contains('cft') || tipo.contains('cfm') ||
                   tipo.contains('formazione') || tipo.contains('evento');
          }).toList();

          // Campetti che non rientrano in nessuna delle due categorie
          final altriCampetti = campetti.where((c) {
            final tipo = (c['tipo'] as String? ?? '').toLowerCase();
            final isSpecialita = tipo.contains('specialit') || tipo.contains('competenza');
            final isEvento = tipo.contains('cft') || tipo.contains('cfm') ||
                             tipo.contains('formazione') || tipo.contains('evento');
            return !isSpecialita && !isEvento;
          }).toList();

          return CustomScrollView(
            slivers: [
              // Header con info anagrafiche
              SliverToBoxAdapter(
                child: _buildHeader(context, profile),
              ),
              // Sezione Contatti Genitori/Emergenza
              if (parents.isNotEmpty)
                _buildSection(context, 'Contatti Genitori / Emergenza', _buildParentsList(context, parents)),
              // Sezione Documenti Censimento
              if (censimenti.isNotEmpty)
                _buildSection(context, 'Documenti Censimento', _buildCensimentiList(context, censimenti)),
              // Sezioni Campetti basate su ruolo/branca
              if (isCapo) ...[
                // PER CAPI: solo "Eventi a cui ha partecipato" con eventi formazione (CFT, CFM)
                if (eventiPartecipazione.isNotEmpty)
                  _buildSection(context, 'Eventi a cui ha partecipato', _buildCampettiList(context, eventiPartecipazione)),
                // Mostra anche altri campetti (ruoli, ecc.) se presenti
                if (altriCampetti.isNotEmpty)
                  _buildSection(context, 'Ruoli e altri', _buildCampettiList(context, altriCampetti)),
              ] else if (isBranco) ...[
                // PER BAMBINI BRANCO: "Specialità" + "Eventi a cui ha partecipato"
                if (specialitaCompetenze.isNotEmpty)
                  _buildSection(context, 'Specialità', _buildCampettiList(context, specialitaCompetenze)),
                if (eventiPartecipazione.isNotEmpty)
                  _buildSection(context, 'Eventi a cui ha partecipato', _buildCampettiList(context, eventiPartecipazione)),
                if (altriCampetti.isNotEmpty)
                  _buildSection(context, 'Altro', _buildCampettiList(context, altriCampetti)),
              ] else ...[
                // PER RAGAZZI (Reparto, Noviziato, Clan): "Specialità e Competenze" + "Eventi a cui ha partecipato"
                if (specialitaCompetenze.isNotEmpty)
                  _buildSection(context, 'Specialità e Competenze', _buildCampettiList(context, specialitaCompetenze)),
                if (eventiPartecipazione.isNotEmpty)
                  _buildSection(context, 'Eventi a cui ha partecipato', _buildCampettiList(context, eventiPartecipazione)),
                if (altriCampetti.isNotEmpty)
                  _buildSection(context, 'Ruoli e altri', _buildCampettiList(context, altriCampetti)),
              ],
              // Empty state se non c'è nulla
              if (parents.isEmpty && censimenti.isEmpty && campetti.isEmpty)
                SliverFillRemaining(
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.person_outline,
                          size: 64,
                          color: Theme.of(context).colorScheme.outline,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Nessun dato aggiuntivo per questo socio in $displayName',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                color: Theme.of(context).colorScheme.onSurfaceVariant,
                              ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'I documenti, specialità e ruoli appariranno qui\nman mano che vengono registrati.',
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
        error: (e, _) => _buildErrorState(context, ref, 'Errore nel caricamento: $e'),
      ),
    );
  }

  Widget _buildErrorState(BuildContext context, WidgetRef ref, String message) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error_outline, size: 64, color: Colors.red),
          const SizedBox(height: 16),
          Text(message, textAlign: TextAlign.center),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            icon: const Icon(Icons.refresh),
            label: const Text('Riprova'),
            onPressed: () {
              ref.invalidate(socioArchiveDetailProvider((annoInizio: annoInizio, profileId: profileId)));
            },
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context, Map<String, dynamic> profile) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final role = profile['role'] as String? ?? 'socio';
    final branch = profile['branch'] as String? ?? 'Non specificato';
    final isCapo = role == 'capo' || role == 'capo gruppo';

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
          Row(
            children: [
              CircleAvatar(
                radius: 40,
                backgroundColor: isCapo
                    ? colorScheme.secondaryContainer
                    : colorScheme.primaryContainer,
                child: Text(
                  '${profile['nome']?[0] ?? ''}${profile['cognome']?[0] ?? ''}'.toUpperCase(),
                  style: TextStyle(
                    color: isCapo
                        ? colorScheme.onSecondaryContainer
                        : colorScheme.onPrimaryContainer,
                    fontWeight: FontWeight.bold,
                    fontSize: 28,
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${profile['nome'] ?? ''} ${profile['cognome'] ?? ''}',
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: isCapo
                                ? colorScheme.secondary.withValues(alpha: 0.15)
                                : colorScheme.primary.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: isCapo
                                  ? colorScheme.secondary.withValues(alpha: 0.5)
                                  : colorScheme.primary.withValues(alpha: 0.5),
                            ),
                          ),
                          child: Text(
                            role.toUpperCase(),
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: isCapo ? colorScheme.secondary : colorScheme.primary,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            branch,
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: colorScheme.onSurfaceVariant,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Divider(color: colorScheme.outlineVariant),
          const SizedBox(height: 12),
          // Dati anagrafici
          _buildInfoRow(context, 'Genere', profile['genere'] ?? 'Non specificato'),
          _buildInfoRow(context, 'Data di nascita', _formatDate(profile['data_di_nascita'])),
          _buildInfoRow(context, 'Email', profile['email'] ?? 'Non specificata'),
          _buildInfoRow(context, 'Telefono', profile['telefono'] ?? 'Non specificato'),
          if (profile['indirizzo'] != null)
            _buildInfoRow(context, 'Indirizzo',
                '${profile['indirizzo']} ${profile['civico'] ?? ''}, ${profile['cap'] ?? ''} ${profile['comune'] ?? ''} ${profile['provincia'] ?? ''}'),
          _buildInfoRow(context, 'Registrato il', _formatDateTime(profile['created_at'])),
        ],
      ),
    );
  }

  Widget _buildInfoRow(BuildContext context, String label, String value) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: theme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w500,
              ),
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

  Widget _buildParentsList(BuildContext context, List parents) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: parents.length,
      itemBuilder: (context, index) {
        final p = parents[index];
        final isEmergency = p['is_emergency_contact'] == true;

        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            leading: Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: isEmergency
                    ? Colors.red.withValues(alpha: 0.1)
                    : Theme.of(context).colorScheme.primaryContainer.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                isEmergency ? Icons.emergency : Icons.person,
                color: isEmergency ? Colors.red : Theme.of(context).colorScheme.primary,
              ),
            ),
            title: Text(
              '${p['nome'] ?? ''} ${p['cognome'] ?? ''}',
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (isEmergency)
                  Container(
                    margin: const EdgeInsets.only(top: 4),
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: Colors.red.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      'CONTATTO EMERGENZA',
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            color: Colors.red,
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ),
                if (p['telefono'] != null)
                  Text('Tel: ${p['telefono']}',
                      style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant)),
                if (p['email'] != null)
                  Text('Email: ${p['email']}',
                      style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant)),
              ],
            ),
            trailing: isEmergency
                ? Icon(Icons.warning_amber_rounded, color: Colors.red, size: 20)
                : null,
          ),
        );
      },
    );
  }

  Widget _buildCensimentiList(BuildContext context, List censimenti) {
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
        final status = c['status'] as String? ?? 'pending';
        final createdAtStr = c['created_at'] as String?;
        DateTime? createdAt;
        if (createdAtStr != null) {
          createdAt = DateTime.tryParse(createdAtStr);
        }
        final validatedAtStr = c['validated_at'] as String?;
        DateTime? validatedAt;
        if (validatedAtStr != null) {
          validatedAt = DateTime.tryParse(validatedAtStr);
        }

        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ExpansionTile(
            leading: Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: getStatusColor(status).withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                _getDocumentIcon(c['document_type'] as String?),
                color: getStatusColor(status),
              ),
            ),
            title: Text(
              c['document_type'] ?? 'Documento',
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (createdAt != null)
                  Text(
                    'Caricato il ${_formatDate(createdAt.toIso8601String())}',
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                      fontSize: 12,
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
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (c['file_url'] != null) ...[
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Icon(Icons.insert_drive_file, size: 18, color: Theme.of(context).colorScheme.primary),
                          const SizedBox(width: 8),
                          Text(
                            'Documento disponibile',
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                  color: Theme.of(context).colorScheme.primary,
                                  fontWeight: FontWeight.w500,
                                ),
                          ),
                        ],
                      ),
                    ],
                    if (validatedAt != null) ...[
                      const SizedBox(height: 8),
                      Text(
                        'Validato il ${_formatDate(validatedAt.toIso8601String())}',
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildCampettiList(BuildContext context, List campetti) {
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

    IconData getCampettoIcon(String tipo) {
      final t = tipo.toLowerCase();
      if (t.contains('specialit')) return Icons.emoji_events;
      if (t.contains('competenza')) return Icons.star;
      if (t.contains('capo squadriglia') || t.contains('squadriglia')) return Icons.groups;
      if (t.contains('guidoncino') || t.contains('verde')) return Icons.flag;
      if (t.contains('maestro')) return Icons.school;
      if (t.contains('candidatur')) return Icons.assignment_turned_in;
      return Icons.badge;
    }

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: campetti.length,
      itemBuilder: (context, index) {
        final c = campetti[index];
        final status = c['status'] as String? ?? 'pending';
        final validatedAtStr = c['validated_at'] as String?;
        DateTime? validatedAt;
        if (validatedAtStr != null) {
          validatedAt = DateTime.tryParse(validatedAtStr);
        }
        // Usa data_inizio e data_fine per le date dell'evento/campo
        final dataInizioStr = c['data_inizio'] as String?;
        DateTime? dataInizio;
        if (dataInizioStr != null) {
          dataInizio = DateTime.tryParse(dataInizioStr);
        }
        final dataFineStr = c['data_fine'] as String?;
        DateTime? dataFine;
        if (dataFineStr != null) {
          dataFine = DateTime.tryParse(dataFineStr);
        }

        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ExpansionTile(
            leading: Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: getStatusColor(status).withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                getCampettoIcon(c['tipo'] as String? ?? ''),
                color: getStatusColor(status),
              ),
            ),
            title: Text(
              c['titolo'] ?? 'Campetto',
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Tipo: ${c['tipo'] ?? 'N/D'}',
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                    fontSize: 12,
                  ),
                ),
                if (dataInizio != null || dataFine != null)
                  Text(
                    'Dal ${dataInizio != null ? _formatDate(dataInizio.toIso8601String()) : 'N/D'} al ${dataFine != null ? _formatDate(dataFine.toIso8601String()) : 'N/D'}',
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                      fontSize: 12,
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
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (validatedAt != null) ...[
                      const SizedBox(height: 8),
                      Text(
                        'Validato il ${_formatDate(validatedAt.toIso8601String())}',
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  IconData _getDocumentIcon(String? documentType) {
    if (documentType == null) return Icons.insert_drive_file;
    final t = documentType.toLowerCase();
    if (t.contains('medic') || t.contains('sanitar') || t.contains('salute')) return Icons.medical_services;
    if (t.contains('privacy') || t.contains('gdpr') || t.contains('consenso')) return Icons.privacy_tip;
    if (t.contains('bonifico') || t.contains('ricevuta') || t.contains('pagament') || t.contains('quot')) return Icons.receipt;
    if (t.contains('certificat') || t.contains('attestat')) return Icons.verified;
    return Icons.insert_drive_file;
  }

  String _formatDate(String? isoDate) {
    if (isoDate == null || isoDate.isEmpty) return 'N/D';
    try {
      final date = DateTime.parse(isoDate);
      const mesi = [
        'gen', 'feb', 'mar', 'apr', 'mag', 'giu',
        'lug', 'ago', 'set', 'ott', 'nov', 'dic'
      ];
      return '${date.day} ${mesi[date.month - 1]} ${date.year}';
    } catch (_) {
      return 'N/D';
    }
  }

  String _formatDateTime(String? isoDateTime) {
    if (isoDateTime == null || isoDateTime.isEmpty) return 'N/D';
    try {
      final date = DateTime.parse(isoDateTime);
      const mesi = [
        'gennaio', 'febbraio', 'marzo', 'aprile', 'maggio', 'giugno',
        'luglio', 'agosto', 'settembre', 'ottobre', 'novembre', 'dicembre'
      ];
      return '${date.day} ${mesi[date.month - 1]} ${date.year} alle ${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
    } catch (_) {
      return 'N/D';
    }
  }
}