// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

// Project imports:
import 'package:scouting_app/core/theme/app_colors.dart';
import 'package:scouting_app/features/auth/providers/auth_provider.dart';
import 'package:scouting_app/features/events/models/event_model.dart';
import 'package:scouting_app/features/events/providers/event_payments_provider.dart';
import 'package:scouting_app/features/events/providers/events_provider.dart';

/// Screen displaying detailed information about an event.
class EventDetailScreen extends ConsumerStatefulWidget {
  /// Creates an [EventDetailScreen] widget.
  const EventDetailScreen({
    required this.event,
    super.key,
  });

  /// The event to display details for.
  final EventModel event;

  @override
  ConsumerState<EventDetailScreen> createState() => _EventDetailScreenState();
}

class _EventDetailScreenState extends ConsumerState<EventDetailScreen>
    with SingleTickerProviderStateMixin {
  TabController? _tabController;
  int? _lastTabCount;
  bool? _lastIsCapo;

  @override
  void dispose() {
    _tabController?.dispose();
    super.dispose();
  }

  TabController _getTabController(bool isCapo, bool hasFee) {
    final tabCount = isCapo ? (hasFee ? 3 : 2) : 1;

    // Recreate controller if tab count or isCapo changed
    if (_tabController == null ||
        _lastTabCount != tabCount ||
        _lastIsCapo != isCapo) {
      _tabController?.dispose();
      _tabController = TabController(length: tabCount, vsync: this);
      _lastTabCount = tabCount;
      _lastIsCapo = isCapo;
    }
    return _tabController!;
  }

  /// Gets the background color for an event based on target branches
  /// Rules:
  /// - Pure yellow for branco-only
  /// - Pure green for reparto-only
  /// - Pure red for clan-only (or fuoco)
  /// - Pure purple for comunità capi-only (or coca) OR for "gruppo" (all 4 branches)
  /// - Blended colors for multi-branch events that don't include all 4 branches
  Color _getBranchBackgroundColor(List<String> targetBranches) {
    if (targetBranches.isEmpty) {
      return Theme.of(context).colorScheme.surface;
    }

    final colors = _mapBranchesToColors(targetBranches);

    // Se non ci sono colori riconosciuti, restituisci superficie
    if (colors.isEmpty) {
      return Theme.of(context).colorScheme.surface;
    }

    // Se c'è un solo colore, restituiscilo puro
    if (colors.length == 1) {
      return colors.first;
    }

    // Verifica se abbiamo tutte e 4 le branche (branco, reparto, clan, comunità capi)
    final hasBranco = colors.contains(AppColors.brancoYellow);
    final hasReparto = colors.contains(AppColors.repartoGreen);
    final hasClan = colors.contains(AppColors.clanRed);
    final hasCoca = colors.contains(AppColors.cocaPurple);

    // Se ci sono tutte e 4 le branche (gruppo completo), restituisci viola puro
    if (hasBranco && hasReparto && hasClan && hasCoca) {
      return AppColors.cocaPurple;
    }

    // Altrimenti, blend dei colori presenti
    return _blendColors(colors);
  }

  /// Maps branch names to their corresponding colors
  List<Color> _mapBranchesToColors(List<String> branches) {
    final colors = <Color>[];
    final normalizedBranches =
        branches.map((b) => b.toLowerCase().trim()).toList();

    for (final branch in normalizedBranches) {
      if (branch == 'branco') {
        colors.add(AppColors.brancoYellow);
      } else if (branch == 'reparto') {
        colors.add(AppColors.repartoGreen);
      } else if (branch == 'clan' ||
          branch == 'fuoco' ||
          branch == 'clan/fuoco') {
        colors.add(AppColors.clanRed);
      } else if (branch == 'comunità capi' ||
          branch == 'coca' ||
          branch == 'co.ca.') {
        colors.add(AppColors.cocaPurple);
      }
      // Nota: 'gruppo' non viene mappato qui - viene gestito in _getBranchBackgroundColor
      // controllando se tutte e 4 le branche sono presenti
    }

    return colors;
  }

  /// Blends multiple colors together by averaging their RGB components
  Color _blendColors(List<Color> colors) {
    if (colors.isEmpty) {
      return Theme.of(context).colorScheme.surface;
    }

    var r = 0;
    var g = 0;
    var b = 0;

    for (final color in colors) {
      r += color.r.toInt();
      g += color.g.toInt();
      b += color.b.toInt();
    }

    final count = colors.length;
    return Color.fromARGB(
      255,
      r ~/ count,
      g ~/ count,
      b ~/ count,
    );
  }

  /// Formats branch names for display in event tiles
  /// - All 4 branches -> "Gruppo"
  /// - Single branch -> short name (e.g., "Co.Ca.", "Branco")
  /// - Multiple branches -> comma-separated short names
  String _formatBranchLabel(List<String> branches) {
    if (branches.isEmpty) return 'Evento';

    final normalized = branches.map((b) => b.toLowerCase().trim()).toList();

    // Check if all 4 branches are present (Gruppo)
    final hasBranco = normalized.contains('branco');
    final hasReparto = normalized.contains('reparto');
    final hasClan = normalized.contains('clan') ||
        normalized.contains('fuoco') ||
        normalized.contains('clan/fuoco');
    final hasCoca = normalized.contains('comunità capi') ||
        normalized.contains('coca') ||
        normalized.contains('co.ca.');

    if (hasBranco && hasReparto && hasClan && hasCoca) {
      return 'Gruppo';
    }

    // Map to short display names
    final shortNames = <String>[];
    for (final branch in normalized) {
      if (branch == 'branco') {
        shortNames.add('Branco');
      } else if (branch == 'reparto') {
        shortNames.add('Reparto');
      } else if (branch == 'clan' ||
          branch == 'fuoco' ||
          branch == 'clan/fuoco') {
        shortNames.add('Clan');
      } else if (branch == 'comunità capi' ||
          branch == 'coca' ||
          branch == 'co.ca.') {
        shortNames.add('Co.Ca.');
      }
    }

    return shortNames.join(', ');
  }

  /// Gets the color for the branch label chip based on target branches
  Color _getBranchLabelColor(List<String> branches) {
    if (branches.isEmpty) return Colors.grey;

    final colors = _mapBranchesToColors(branches);

    if (colors.isEmpty) return Colors.grey;

    // Single branch -> use that branch's color
    if (colors.length == 1) {
      return colors.first;
    }

    // All 4 branches (Gruppo) -> purple
    final hasBranco = colors.contains(AppColors.brancoYellow);
    final hasReparto = colors.contains(AppColors.repartoGreen);
    final hasClan = colors.contains(AppColors.clanRed);
    final hasCoca = colors.contains(AppColors.cocaPurple);

    if (hasBranco && hasReparto && hasClan && hasCoca) {
      return AppColors.cocaPurple;
    }

    // Multiple branches -> blend
    return _blendColors(colors);
  }

  @override
  Widget build(BuildContext context) {
    final profile = ref.watch(authProvider).profile;
    final role = profile?['role'] ?? 'socio';
    final isCapo = role == 'capo' || role == 'capo gruppo';
    final isCreator =
        profile != null && widget.event.createdBy == profile['id'];

    final branchBackgroundColor =
        _getBranchBackgroundColor(widget.event.targetBranches);
    final hasFee = widget.event.fee != null;

    // Per i capi: se c'è una quota mostriamo 3 tab, altrimenti 2 (Dettagli + Presenze)
    // Per i soci: sempre solo Dettagli
    final tabController = _getTabController(isCapo, hasFee);

    final tabs = isCapo
        ? [
            const Tab(text: 'Dettagli'),
            const Tab(text: 'Presenze'),
            if (hasFee) const Tab(text: 'Quote'),
          ]
        : <Tab>[];

    return Scaffold(
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) => [
          SliverOverlapAbsorber(
            handle: NestedScrollView.sliverOverlapAbsorberHandleFor(context),
            sliver: SliverAppBar(
              expandedHeight: 100,
              pinned: true,
              forceElevated: innerBoxIsScrolled,
              flexibleSpace: FlexibleSpaceBar(
                title: Text(
                  widget.event.title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    shadows: [Shadow(color: Colors.black45, blurRadius: 4)],
                  ),
                ),
                background: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        branchBackgroundColor,
                        branchBackgroundColor.withValues(alpha: 0.7),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  child: Center(
                    child: Icon(
                      _eventTypeIcon(widget.event.eventType),
                      size: 80,
                      color: Colors.white.withValues(alpha: 0.2),
                    ),
                  ),
                ),
              ),
              actions: [
                if (isCapo || isCreator)
                  PopupMenuButton<String>(
                    icon: const Icon(Icons.more_vert, color: Colors.white),
                    onSelected: (value) async {
                      if (value == 'edit') {
                        await context.push('/events/edit', extra: widget.event);
                      } else if (value == 'delete') {
                        final confirm = await showDialog<bool>(
                          context: context,
                          builder: (ctx) => AlertDialog(
                            title: const Text('Elimina evento'),
                            content: const Text(
                                'Sei sicuro di voler eliminare questo evento?',
                              ),
                            actions: [
                              TextButton(
                                  onPressed: () => Navigator.pop(ctx, false),
                                  child: const Text('Annulla'),
                              ),
                              TextButton(
                                onPressed: () => Navigator.pop(ctx, true),
                                child: const Text(
                                  'Elimina',
                                  style: TextStyle(color: Colors.red),
                                ),
                              ),
                            ],
                          ),
                        );
                        if (mounted && (confirm ?? false)) {
                          await ref
                              .read(eventsProvider.notifier)
                              .deleteEvent(widget.event.id);
                          if (mounted && context.mounted) context.pop();
                        }
                      }
                    },
                    itemBuilder: (_) => [
                      if (isCapo || isCreator)
                        const PopupMenuItem(
                            value: 'edit',
                            child: ListTile(
                              leading: Icon(Icons.edit),
                              title: Text('Modifica'),
                            ),
                          ),
                      if (isCapo || isCreator)
                        const PopupMenuItem(
                          value: 'delete',
                          child: ListTile(
                            leading: Icon(Icons.delete, color: Colors.red),
                            title: Text(
                              'Elimina',
                              style: TextStyle(color: Colors.red),
                            ),
                          ),
                        ),
                    ],
                  ),
              ],
              bottom: isCapo
                  ? PreferredSize(
                      preferredSize: const Size.fromHeight(48),
                      child: ColoredBox(
                        color: branchBackgroundColor,
                        child: TabBar(
                          controller: tabController,
                          labelColor: Colors.white,
                          unselectedLabelColor: Colors.white70,
                          indicatorColor: Colors.white,
                          tabs: tabs,
                        ),
                      ),
                    )
                  : null,
            ),
          ),
        ],
        body: isCapo
            ? TabBarView(
                controller: tabController,
                children: [
                  _buildDetailsTab(context, profile),
                  _buildAttendanceTab(context, profile),
                  if (hasFee) _buildPaymentsTab(context, profile),
                ],
              )
            : _buildDetailsTab(context, profile),
      ),
    );
  }

  // ─── TAB DETTAGLI ────────────────────────────────────────────────────────────

  Widget _buildDetailsTab(BuildContext context, Map<String, dynamic>? profile) {
    final e = widget.event;
    final dateFormat = DateFormat('EEEE d MMMM yyyy', 'it_IT');
    final timeFormat = DateFormat('HH:mm');
    final role = profile?['role'] ?? 'socio';
    final isAdult = profile?['is_adult'] == true;
    final canConfirm = isAdult ||
        role == 'socio'; // tutti i soci maggiorenni possono confermare

    final branchLabel = _formatBranchLabel(e.targetBranches);
    final branchColor = _getBranchLabelColor(e.targetBranches);

    return Builder(
      builder: (context) => CustomScrollView(
        key: const PageStorageKey('details'),
        slivers: [
          SliverOverlapInjector(
            handle: NestedScrollView.sliverOverlapAbsorberHandleFor(context),
          ),
          SliverPadding(
            padding: const EdgeInsets.all(16),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                // Branche destinatarie (invece del tipo evento)
                _infoChip(branchLabel, branchColor),

                const SizedBox(height: 16),

                // Date e orari
                _infoCard(
                  icon: Icons.calendar_today,
                  title: 'Data e orario',
                  content:
                      '${dateFormat.format(e.startDate)}\n${timeFormat.format(e.startDate)} – ${timeFormat.format(e.endDate)}',
                ),

                // Luogo
                if (e.location != null && e.location!.isNotEmpty)
                  _infoCard(
                    icon: Icons.location_on,
                    title: 'Luogo',
                    content: e.location!,
                  ),

                // Descrizione
                if (e.description != null && e.description!.isNotEmpty)
                  _infoCard(
                    icon: Icons.description,
                    title: 'Descrizione',
                    content: e.description!,
                  ),

                // Quota
                if (e.fee != null)
                  _infoCard(
                    icon: Icons.euro,
                    title: 'Quota di partecipazione',
                    content: '€ ${e.fee!.toStringAsFixed(2)}',
                    contentColor: Colors.green,
                  )
                else
                  _infoCard(
                    icon: Icons.euro,
                    title: 'Quota di partecipazione',
                    content: 'Questo evento non prevede una quota',
                    contentColor: Colors.grey,
                  ),

                // Target (solo capi)
                if (profile != null &&
                    (profile['role'] == 'capo' ||
                        profile['role'] == 'capo gruppo')) ...[
                  if (e.targetBranches.isNotEmpty)
                    _infoCard(
                      icon: Icons.groups,
                      title: 'Branche destinatarie',
                      content: e.targetBranches.join(', '),
                    ),
                  if (e.targetRoles.isNotEmpty)
                    _infoCard(
                      icon: Icons.badge,
                      title: 'Ruoli destinatari',
                      content: e.targetRoles.join(', '),
                    ),
                ],

                const SizedBox(height: 20),

                // Pulsante conferma presenza (soci maggiorenni)
                if (canConfirm) ...[
                  const Text(
                    'La tua partecipazione',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  const SizedBox(height: 10),
                  _AttendanceConfirmationWidget(
                      event: widget.event,
                      profile: profile,
                    ),
                ],

                const SizedBox(height: 20),

                // Pulsante gestione logistica (solo capi)
                // Solo i capi possono aggiungere/rimuovere membri del gruppo logistico
                if (profile != null &&
                    (profile['role'] == 'capo' ||
                        profile['role'] == 'capo gruppo')) ...[
                  if (e.logisticsUserIds.isNotEmpty ||
                      profile['role'] == 'capo' ||
                      profile['role'] == 'capo gruppo')
                    OutlinedButton.icon(
                      icon: const Icon(Icons.local_shipping, size: 20),
                      label: const Text('Gestisci Logistica'),
                      onPressed: () =>
                          context.push('/events/logistics', extra: e),
                    ),
                ],

                const SizedBox(height: 20),

                // Pulsante gestione quote (se prevede quota ed è capo/logistica)
                if (e.fee != null) ...[
                  if (profile != null &&
                      (profile['role'] == 'capo' ||
                          profile['role'] == 'capo gruppo' ||
                          (e.isLogisticsMember(profile['id'] as String)))) ...[
                    ElevatedButton.icon(
                      icon: const Icon(Icons.euro),
                      label: const Text('Gestisci Quote'),
                      onPressed: () =>
                          context.push('/events/payments', extra: e),
                    ),
                  ] else ...[
                    // Socio: mostra solo il suo stato pagamento
                    _SocioPaymentStatusWidget(
                        event: widget.event,
                        profile: profile,
                      ),
                  ],
                ],
              ]),
            ),
          ),
        ],
      ),
    );
  }

  // ─── TAB PRESENZE (solo capi) ─────────────────────────────────────────────

  Widget _buildAttendanceTab(
      BuildContext context, Map<String, dynamic>? profile,
    ) {
    final paymentsAsync = ref.watch(eventPaymentsProvider(widget.event));

    return paymentsAsync.when(
      data: (data) {
        final participants = data['participants'] as List<Map<String, dynamic>>;
        if (participants.isEmpty) {
          return Builder(
            builder: (context) => CustomScrollView(
              slivers: [
                SliverOverlapInjector(
                  handle:
                      NestedScrollView.sliverOverlapAbsorberHandleFor(context),
                ),
                const SliverFillRemaining(
                  child: Center(child: Text('Nessun partecipante registrato.')),
                ),
              ],
            ),
          );
        }

        final present =
            participants.where((p) => p['actual_present'] == true).length;
        final absent =
            participants.where((p) => p['actual_present'] == false).length;
        final pending = participants.length - present - absent;

        return Builder(
          builder: (context) => CustomScrollView(
            key: const PageStorageKey('attendance'),
            slivers: [
              SliverOverlapInjector(
                handle:
                    NestedScrollView.sliverOverlapAbsorberHandleFor(context),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _statBadge('Presenti', present, Colors.green),
                      _statBadge('Assenti', absent, Colors.red),
                      _statBadge('N/D', pending, Colors.grey),
                    ],
                  ),
                ),
              ),
              const SliverToBoxAdapter(child: Divider(height: 1)),
              SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final p = participants[index];
                    final nome =
                        '${p['nome'] ?? ''} ${p['cognome'] ?? ''}'.trim();
                    final isPresent = p['actual_present'];

                    return ListTile(
                      leading: CircleAvatar(
                        backgroundColor: isPresent == true
                            ? Colors.green.withValues(alpha: 0.2)
                            : isPresent == false
                                ? Colors.red.withValues(alpha: 0.2)
                                : Colors.grey.withValues(alpha: 0.2),
                        child: Text(
                          nome.isNotEmpty ? nome[0].toUpperCase() : '?',
                          style: TextStyle(
                            color: isPresent == true
                                ? Colors.green
                                : isPresent == false
                                    ? Colors.red
                                    : Colors.grey,
                          ),
                        ),
                      ),
                      title: Text(nome,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                      subtitle: Text(p['branch'] as String? ?? ''),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: Icon(
                              Icons.check_circle,
                              color: isPresent == true
                                  ? Colors.green
                                  : Colors.grey.shade300,
                            ),
                            onPressed: () => ref
                                .read(eventPaymentsProvider(widget.event)
                                    .notifier,)
                                .markAttendance(
                                  userId: p['id'] as String,
                                  present: true,
                                ),
                            tooltip: 'Presente',
                          ),
                          IconButton(
                            icon: Icon(
                              Icons.cancel,
                              color: isPresent == false
                                  ? Colors.red
                                  : Colors.grey.shade300,
                            ),
                            onPressed: () => ref
                                .read(eventPaymentsProvider(widget.event)
                                    .notifier,)
                                .markAttendance(
                                  userId: p['id'] as String,
                                  present: false,
                                ),
                            tooltip: 'Assente',
                          ),
                        ],
                      ),
                    );
                  },
                  childCount: participants.length,
                ),
              ),
            ],
          ),
        );
      },
      loading: () => Builder(
        builder: (context) => CustomScrollView(
          slivers: [
            SliverOverlapInjector(
              handle: NestedScrollView.sliverOverlapAbsorberHandleFor(context),
            ),
            const SliverFillRemaining(
              child: Center(child: CircularProgressIndicator()),
            ),
          ],
        ),
      ),
      error: (err, _) => Builder(
        builder: (context) => CustomScrollView(
          slivers: [
            SliverOverlapInjector(
              handle: NestedScrollView.sliverOverlapAbsorberHandleFor(context),
            ),
            SliverFillRemaining(
              child: Center(child: Text('Errore: $err')),
            ),
          ],
        ),
      ),
    );
  }

  // ─── TAB QUOTE (solo capi) ────────────────────────────────────────────────

  Widget _buildPaymentsTab(
      BuildContext context, Map<String, dynamic>? profile,
    ) {
    return Builder(
      builder: (context) => CustomScrollView(
        slivers: [
          SliverOverlapInjector(
            handle: NestedScrollView.sliverOverlapAbsorberHandleFor(context),
          ),
          SliverFillRemaining(
            child: Center(
              child: widget.event.fee == null
                  ? const Text('Questo evento non prevede una quota.')
                  : ElevatedButton.icon(
                      icon: const Icon(Icons.euro),
                      label: const Text('Apri Gestione Quote'),
                      onPressed: () =>
                          context.push('/events/payments', extra: widget.event),
                    ),
            ),
          ),
        ],
      ),
    );
  }

  // ─── HELPERS ─────────────────────────────────────────────────────────────────

  Widget _infoCard({
    required IconData icon,
    required String title,
    required String content,
    Color? contentColor,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: Icon(icon, color: Theme.of(context).colorScheme.primary),
        title: Text(title,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
        ),
        subtitle: Text(
          content,
          style: TextStyle(
            color: contentColor ?? Theme.of(context).colorScheme.onSurface,
            fontSize: 14,
          ),
        ),
      ),
    );
  }

  Widget _infoChip(String label, Color color) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: color.withValues(alpha: 0.35),
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w700,
            fontSize: 14,
            letterSpacing: 0.3,
          ),
        ),
      ),
    );
  }

  Widget _statBadge(String label, int count, Color color) {
    return Column(
      children: [
        Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.12),
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Text(
              '$count',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 20,
                color: color,
              ),
            ),
          ),
        ),
        const SizedBox(height: 6),
        Text(label,
            style: TextStyle(
                color: color, fontWeight: FontWeight.w600, fontSize: 12,
            ),
          ),
      ],
    );
  }

  IconData _eventTypeIcon(String type) {
    switch (type) {
      case 'Riunione':
        return Icons.groups_2;
      case 'Uscita':
        return Icons.hiking;
      case 'Campo':
        return Icons.cabin;
      default:
        return Icons.event;
    }
  }
}

// ─── WIDGET CONFERMA PRESENZA ─────────────────────────────────────────────────

class _AttendanceConfirmationWidget extends ConsumerStatefulWidget {
  const _AttendanceConfirmationWidget({
    required this.event,
    required this.profile,
  });
  final EventModel event;
  final Map<String, dynamic>? profile;

  @override
  ConsumerState<_AttendanceConfirmationWidget> createState() =>
      _AttendanceConfirmationWidgetState();
}

class _AttendanceConfirmationWidgetState
    extends ConsumerState<_AttendanceConfirmationWidget> {
  String _status = 'pending'; // pending, confirmed, declined
  bool _loading = false;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton.icon(
            icon: const Icon(Icons.check_circle_outline),
            label: const Text('Confermo'),
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.green,
              side: BorderSide(
                color: _status == 'confirmed' ? Colors.green : Colors.grey,
                width: _status == 'confirmed' ? 2 : 1,
              ),
              backgroundColor: _status == 'confirmed'
                  ? Colors.green.withValues(alpha: 0.1)
                  : null,
            ),
            onPressed: _loading ? null : () => _setAttendance('confirmed'),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: OutlinedButton.icon(
            icon: const Icon(Icons.cancel_outlined),
            label: const Text('Non vengo'),
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.red,
              side: BorderSide(
                color: _status == 'declined' ? Colors.red : Colors.grey,
                width: _status == 'declined' ? 2 : 1,
              ),
              backgroundColor: _status == 'declined'
                  ? Colors.red.withValues(alpha: 0.1)
                  : null,
            ),
            onPressed: _loading ? null : () => _setAttendance('declined'),
          ),
        ),
      ],
    );
  }

  Future<void> _setAttendance(String status) async {
    setState(() => _loading = true);
    try {
      final userId = widget.profile?['id'] as String?;
      if (userId == null) return;

      await ref
          .read(eventPaymentsProvider(widget.event).notifier)
          .confirmAttendance(userId: userId, status: status);

      if (mounted) setState(() => _status = status);
    } on Exception catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Errore: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }
}

// ─── WIDGET STATO PAGAMENTO SOCIO ────────────────────────────────────────────

class _SocioPaymentStatusWidget extends ConsumerWidget {
  const _SocioPaymentStatusWidget({required this.event, required this.profile});
  final EventModel event;
  final Map<String, dynamic>? profile;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Recupera il pagamento del socio stesso
    final paymentsAsync = ref.watch(eventPaymentsProvider(event));

    return paymentsAsync.when(
      data: (data) {
        final participants = data['participants'] as List<Map<String, dynamic>>;
        final userId = profile?['id'] as String?;
        final myEntry =
            participants.where((p) => p['id'] == userId).firstOrNull;

        if (myEntry == null) return const SizedBox.shrink();

        final hasPaid = myEntry['has_paid'] == true;

        return Card(
          color: hasPaid
              ? Colors.green.withValues(alpha: 0.1)
              : Colors.orange.withValues(alpha: 0.1),
          child: ListTile(
            leading: Icon(
              hasPaid ? Icons.check_circle : Icons.pending,
              color: hasPaid ? Colors.green : Colors.orange,
            ),
            title: Text(
              hasPaid ? 'Quota pagata' : 'Quota da pagare',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: hasPaid ? Colors.green : Colors.orange,
              ),
            ),
            subtitle: Text(
              hasPaid
                  ? 'Il capo ha confermato il pagamento'
                  : 'Quota: € ${event.fee!.toStringAsFixed(2)}. Il capo verificherà il tuo bonifico.',
            ),
          ),
        );
      },
      loading: () => const SizedBox(
          height: 48,
          child: Center(child: CircularProgressIndicator()),
        ),
      error: (_, __) => const SizedBox.shrink(),
    );
  }
}
