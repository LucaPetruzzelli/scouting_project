// lib/features/profile/screens/profile_screen.dart

// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

// Project imports:
import 'package:scouting_app/core/theme/theme_provider.dart';
import 'package:scouting_app/features/auth/providers/auth_provider.dart';
import 'package:scouting_app/features/profile/widgets/profile_campetti_section.dart';
import 'package:scouting_app/features/profile/widgets/profile_specialties_section.dart';
import 'package:scouting_app/features/profile/widgets/scout_card.dart';

/// Screen for displaying and managing the user's profile.
class ProfileScreen extends ConsumerWidget {
  /// Creates a [ProfileScreen] widget.
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);
    final profile = authState.profile;
    final themeState = ref.watch(themeProvider);
    final themeMode = themeState.mode;

    if (profile == null) {
      return const Center(child: CircularProgressIndicator());
    }

    // Extract values for conditional check
    final roleName = profile['role'] as String?;
    final branch = profile['branch'] as String?;
    final jungleName = profile['jungle_name'] as String?;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profilo'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              showDialog<void>(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('Impostazioni'),
                  content: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      ListTile(
                        leading: const Icon(Icons.light_mode),
                        title: const Text('Tema Chiaro'),
                        trailing: Radio<ThemeMode>(
                          value: ThemeMode.light,
                          groupValue: themeMode,
                          onChanged: (mode) {
                            ref.read(themeProvider.notifier).setTheme(mode!);
                            Navigator.pop(context);
                          },
                        ),
                      ),
                      ListTile(
                        leading: const Icon(Icons.dark_mode),
                        title: const Text('Tema Scuro'),
                        trailing: Radio<ThemeMode>(
                          value: ThemeMode.dark,
                          groupValue: themeMode,
                          onChanged: (mode) {
                            ref.read(themeProvider.notifier).setTheme(mode!);
                            Navigator.pop(context);
                          },
                        ),
                      ),
                      ListTile(
                        leading: const Icon(Icons.brightness_auto),
                        title: const Text('Automatico'),
                        trailing: Radio<ThemeMode>(
                          value: ThemeMode.system,
                          groupValue: themeMode,
                          onChanged: (mode) {
                            ref.read(themeProvider.notifier).setTheme(mode!);
                            Navigator.pop(context);
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Card identità
            ScoutCard(
              name: profile['nome'] as String? ?? 'Scout',
              surname: profile['cognome'] as String? ?? '',
              role: profile['role'] as String? ?? 'socio',
              branch: profile['branch'] as String? ?? 'Non assegnata',
              jungleName: profile['jungle_name'] as String?,
            ),
            const SizedBox(height: 8),

            // Soprannome (solo capi branco): chip informativo
            if ((roleName == 'capo' || roleName == 'capo gruppo') &&
                branch == 'l/c' &&
                jungleName != null &&
                jungleName.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Chip(
                  avatar: const Icon(Icons.forest, size: 18),
                  label: Text('Soprannome della giungla: $jungleName'),
                  backgroundColor:
                      Theme.of(context).colorScheme.secondaryContainer,
                ),
              ),

            const SizedBox(height: 24),
            const Divider(),
            const SizedBox(height: 8),

            // Sezione Censimento (Privata)
            ListTile(
              leading: const Icon(Icons.security, color: Colors.blue),
              title: const Text('Gestione Censimento'),
              subtitle:
                  const Text('Ricevuta bonifico e stato di registrazione'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                context.push('/profile/censimento');
              },
            ),

            const SizedBox(height: 8),
            const Divider(),
            const SizedBox(height: 16),

            // Sezione Campetti
            ProfileCampettiSection(profile: profile),
            const SizedBox(height: 24),
            const Divider(),
            const SizedBox(height: 16),

            // Sezione Specialità e Competenze (solo soci L/C ed E/G)
            _buildSpecialtiesSection(profile),

            // Placeholder per sezioni future
            if (!_profileIsSocioWithSpecialties(profile))
              Center(
                child: Text(
                  'Altre sezioni del profilo in arrivo...',
                  style: TextStyle(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// Checks if the profile is a soci (member) with specialties.
bool _profileIsSocioWithSpecialties(Map<String, dynamic>? profile) {
  if (profile == null) return false;
  final role = profile['role'] ?? 'socio';
  final branch = profile['branch'] ?? 'Non assegnata';
  final isSocio = role == 'socio';
  return isSocio && (branch == 'l/c' || branch == 'e/g');
}

/// Builds the specialties section widget.
Widget _buildSpecialtiesSection(Map<String, dynamic>? profile) {
  if (!_profileIsSocioWithSpecialties(profile)) {
    return const SizedBox.shrink();
  }
  return Column(
    children: [
      ProfileSpecialtiesSection(profile: profile),
      const SizedBox(height: 24),
    ],
  );
}
