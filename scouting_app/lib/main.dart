// lib/main.dart

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:scouting_app/core/router/app_router.dart';
import 'package:scouting_app/core/services/push_notification_service.dart';
import 'package:scouting_app/core/theme/app_theme.dart';
import 'package:scouting_app/core/theme/theme_provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Inizializza le variabili d'ambiente
  await dotenv.load();

  // Inizializza formattazione date italiana
  await initializeDateFormatting('it_IT');

  // Inizializza Supabase
  await Supabase.initialize(
    url: dotenv.env['SUPABASE_URL'] ?? '',
    publishableKey: dotenv.env['SUPABASE_ANON_KEY'] ?? '',
  );

  // Inizializza Firebase e le Notifiche Push
  await Firebase.initializeApp();
  await PushNotificationService().init();

  runApp(const ProviderScope(child: ScoutingApp()));
}

/// Root widget of the Scouting application.
///
/// Wraps the app in a [ProviderScope] for Riverpod state management
/// and uses the router for navigation.
class ScoutingApp extends ConsumerWidget {
  /// Creates a [ScoutingApp] widget.
  const ScoutingApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeState = ref.watch(themeProvider);
    final themeMode = themeState.mode;
    final router = ref.watch(routerProvider);

    return MaterialApp.router(
      title: 'Scouting',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeMode,
      routerConfig: router,
      debugShowCheckedModeBanner: false,
    );
  }
}
