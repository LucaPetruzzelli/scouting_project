// Dart imports:
import 'dart:async';

// Package imports:
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scouting_app/core/services/push_notification_service.dart';
import 'package:scouting_app/features/auth/repositories/auth_repository.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'auth_provider.freezed.dart';

/// Authentication status enum for tracking user state.
enum AuthStatus {
  /// Initial state before authentication check
  initial,

  /// User is not authenticated
  unauthenticated,

  /// User is authenticated but profile is pending approval
  authenticatedPending,

  /// User is authenticated and active
  authenticatedActive,
}

/// Auth state containing user authentication information.
///
/// This class is used with Freezed to create immutable auth state objects.
/// It holds the current authentication status, the authenticated user (if any),
/// and the user profile data (if loaded).
///
/// [status] - Current authentication status
/// [user] - Authenticated user (null if not authenticated)
/// [profile] - User profile data (may be null if not yet loaded)
@freezed
class AuthState with _$AuthState {
  /// Creates an [AuthState] with the provided authentication data.
  const factory AuthState({
    /// Current authentication status
    @Default(AuthStatus.initial) AuthStatus status,

    /// Authenticated user (null if not authenticated)
    User? user,

    /// User profile data (may be null if not yet loaded)
    Map<String, dynamic>? profile,
  }) = _AuthState;
}

/// Provider for auth state notifier.
///
/// Manages authentication state throughout the application lifecycle.
final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier(ref.read(authRepositoryProvider));
});

/// Notifier for authentication state management.
class AuthNotifier extends StateNotifier<AuthState> {
  /// Creates an [AuthNotifier] with the provided repository.
  AuthNotifier(this._authRepository) : super(const AuthState()) {
    _init();
  }
  final AuthRepository _authRepository;

  void _init() {
    Supabase.instance.client.auth.onAuthStateChange.listen((data) async {
      final event = data.event;
      final session = data.session;

      if (session == null || event == AuthChangeEvent.signedOut) {
        state = const AuthState(status: AuthStatus.unauthenticated);
      } else {
        // L'utente Ã¨ loggato, recuperiamo il profilo
        final user = session.user;
        final profile = await _authRepository.getProfile(user.id);

        // Salva il token FCM per le notifiche push
        await PushNotificationService().saveTokenToSupabase(user.id);

        if (profile != null) {
          final statusString = profile['status'] as String?;
          if (statusString == 'active') {
            state = AuthState(
              status: AuthStatus.authenticatedActive,
              user: user,
              profile: profile,
            );
          } else {
            // Se Ã¨ pending, rejected, o altro
            state = AuthState(
              status: AuthStatus.authenticatedPending,
              user: user,
              profile: profile,
            );
          }
        } else {
          // Profilo non trovato (anomalia o appena creato)
          state =
              AuthState(status: AuthStatus.authenticatedPending, user: user);
        }
      }
    });
  }

  /// Refreshes the user profile data from the server.
  Future<void> refreshProfile() async {
    final user = state.user;
    if (user != null) {
      final profile = await _authRepository.getProfile(user.id);
      if (profile != null) {
        final statusString = profile['status'] as String?;
        if (statusString == 'active') {
          state = AuthState(
            status: AuthStatus.authenticatedActive,
            user: user,
            profile: profile,
          );
        } else {
          state = AuthState(
            status: AuthStatus.authenticatedPending,
            user: user,
            profile: profile,
          );
        }
      }
    }
  }

  /// Signs in with the provided email and password.
  Future<bool> signIn(String email, String password) async {
    return _authRepository.signIn(email: email, password: password);
  }

  /// Signs out the current user.
  Future<void> signOut() async {
    await _authRepository.signOut();
  }
}
