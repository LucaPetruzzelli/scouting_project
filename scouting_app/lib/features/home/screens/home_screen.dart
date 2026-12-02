import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../auth/providers/auth_provider.dart';
import 'package:go_router/go_router.dart';
import '../../notifications/providers/notifications_provider.dart';

import '../widgets/greeting_header.dart';
import '../widgets/soci_dashboard.dart';
import '../widgets/capi_dashboard.dart';
import '../../profile/screens/profile_screen.dart';
import '../../calendar/screens/calendar_screen.dart';
import '../../search/screens/search_members_screen.dart';
import '../../management/screens/management_screen.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);

    if (authState.status == AuthStatus.authenticatedPending) {
      return _buildPendingScreen(context, ref);
    }

    if (authState.status == AuthStatus.authenticatedActive) {
      return _buildActiveScreen(context, ref, authState.profile);
    }

    return const Scaffold(body: Center(child: CircularProgressIndicator()));
  }

  Widget _buildPendingScreen(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('In attesa'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => ref.read(authProvider.notifier).signOut(),
          ),
        ],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.hourglass_empty, size: 64, color: Theme.of(context).colorScheme.primary),
              const SizedBox(height: 24),
              Text(
                'Richiesta Inviata!',
                style: Theme.of(context).textTheme.headlineMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Text(
                'Il tuo account è attualmente in attesa di approvazione da parte di un Capo Unità. Riprova ad accedere più tardi.',
                style: Theme.of(context).textTheme.bodyLarge,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),
              ElevatedButton.icon(
                icon: const Icon(Icons.refresh),
                label: const Text('Aggiorna Stato'),
                onPressed: () => ref.read(authProvider.notifier).refreshProfile(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActiveScreen(BuildContext context, WidgetRef ref, Map<String, dynamic>? profile) {
    final role = profile?['role'] ?? 'socio';
    final isCapo = role == 'capo' || role == 'capo gruppo';

    // Build navigation destinations dynamically based on role
    final destinations = <NavigationDestination>[
      const NavigationDestination(
        icon: Icon(Icons.dashboard_outlined),
        selectedIcon: Icon(Icons.dashboard),
        label: 'Home',
      ),
      const NavigationDestination(
        icon: Icon(Icons.calendar_month_outlined),
        selectedIcon: Icon(Icons.calendar_month),
        label: 'Calendario',
      ),
      const NavigationDestination(
        icon: Icon(Icons.search_outlined),
        selectedIcon: Icon(Icons.search),
        label: 'Ricerca',
      ),
      if (isCapo)
        const NavigationDestination(
          icon: Icon(Icons.admin_panel_settings_outlined),
          selectedIcon: Icon(Icons.admin_panel_settings),
          label: 'Gestione',
        ),
      const NavigationDestination(
        icon: Icon(Icons.person_outline),
        selectedIcon: Icon(Icons.person),
        label: 'Profilo',
      ),
    ];

    // Adjust selected index if it's out of bounds (e.g., user was on Gestione tab but is no longer a capo)
    final adjustedIndex = _selectedIndex < destinations.length ? _selectedIndex : 0;

    return Scaffold(
      appBar: adjustedIndex == 0
          ? AppBar(
              title: const Text('AGESCI Bari 10'),
              actions: [
                Consumer(
                  builder: (context, ref, child) {
                    final notifState = ref.watch(notificationsProvider);
                    final count = notifState.value?.where((n) => !n.isRead).length ?? 0;

                    return IconButton(
                      icon: Badge(
                        isLabelVisible: count > 0,
                        label: Text(count.toString()),
                        child: const Icon(Icons.notifications_none),
                      ),
                      onPressed: () => context.push('/notifications'),
                    );
                  },
                ),
                IconButton(
                  icon: const Icon(Icons.logout),
                  onPressed: () => ref.read(authProvider.notifier).signOut(),
                ),
              ],
            )
          : null,
      body: _buildBody(profile, isCapo, adjustedIndex),
      bottomNavigationBar: _ResponsiveNavigationBar(
        selectedIndex: adjustedIndex,
        onDestinationSelected: (idx) => setState(() => _selectedIndex = idx),
        destinations: destinations,
      ),
    );
  }

  Widget _buildBody(Map<String, dynamic>? profile, bool isCapo, int adjustedIndex) {
    // Map the adjusted index to the correct screen
    // Index 0: Home, 1: Calendario, 2: Ricerca, 3: Gestione (if capo) or Profilo, 4: Profilo (if capo)
    if (isCapo) {
      switch (adjustedIndex) {
        case 0:
          return _buildDashboard(profile);
        case 1:
          return const CalendarScreen();
        case 2:
          return const SearchMembersScreen();
        case 3:
          return const ManagementScreen();
        case 4:
          return const ProfileScreen();
        default:
          return _buildDashboard(profile);
      }
    } else {
      // Socio: Home, Calendario, Ricerca, Profilo (indices 0, 1, 2, 3)
      switch (adjustedIndex) {
        case 0:
          return _buildDashboard(profile);
        case 1:
          return const CalendarScreen();
        case 2:
          return const SearchMembersScreen();
        case 3:
          return const ProfileScreen();
        default:
          return _buildDashboard(profile);
      }
    }
  }

  Widget _buildDashboard(Map<String, dynamic>? profile) {
    final role = profile?['role'] ?? 'socio';
    final isCapo = role == 'capo' || role == 'capo gruppo';

    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        GreetingHeader(profile: profile),
        const SizedBox(height: 32),
        if (isCapo)
          CapiDashboard(profile: profile)
        else
          SociDashboard(profile: profile),
      ],
    );
  }
}

/// A responsive NavigationBar that dynamically adjusts label font size
/// to ensure text always fits on a single line regardless of screen width.
class _ResponsiveNavigationBar extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onDestinationSelected;
  final List<NavigationDestination> destinations;

  const _ResponsiveNavigationBar({
    required this.selectedIndex,
    required this.onDestinationSelected,
    required this.destinations,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Calculate the available width per destination
        final screenWidth = constraints.maxWidth;
        final destinationCount = destinations.length;
        final itemWidth = screenWidth / destinationCount;

        // Find the longest label to determine required font size
        String longestLabel = '';
        for (final dest in destinations) {
          if (dest.label.length > longestLabel.length) {
            longestLabel = dest.label;
          }
        }

        // Estimate the maximum font size that fits on one line
        // Using a rough character width estimation for the label font
        const double minFontSize = 10.0;
        const double maxFontSize = 14.0;

        // Calculate based on longest label length and available width
        // Average character width at 12pt is ~6-7px, add padding for icons
        final estimatedCharWidth = 7.0;
        final requiredWidth = longestLabel.length * estimatedCharWidth + 32; // 32px for icon + padding
        final scaleFactor = (itemWidth / requiredWidth).clamp(0.7, 1.0);
        final fontSize = (12 * scaleFactor).clamp(minFontSize, maxFontSize);

        return NavigationBarTheme(
          data: NavigationBarThemeData(
            height: 72,
            labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
            labelTextStyle: WidgetStateProperty.resolveWith<TextStyle>((states) {
              final isSelected = states.contains(WidgetState.selected);
              final colorScheme = Theme.of(context).colorScheme;
              return TextStyle(
                fontSize: fontSize,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                color: isSelected ? colorScheme.primary : colorScheme.onSurfaceVariant,
                overflow: TextOverflow.ellipsis,
              );
            }),
          ),
          child: NavigationBar(
            selectedIndex: selectedIndex,
            onDestinationSelected: onDestinationSelected,
            destinations: destinations,
          ),
        );
      },
    );
  }
}
