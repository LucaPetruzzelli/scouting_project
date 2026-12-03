// Dart imports:
import 'dart:async';

// Flutter imports:
import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Provider for [AuthRepository] which handles user authentication operations.
final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepository(Supabase.instance.client);
});

/// Repository for user authentication operations.
///
/// Handles user sign-up, sign-in, sign-out, and profile retrieval
/// using Supabase authentication services.
class AuthRepository {
  /// Creates an [AuthRepository] with the given [SupabaseClient].
  AuthRepository(this._supabase);
  final SupabaseClient _supabase;

  /// Registers a new user with detailed profile information.
  ///
  /// Creates a user account in Supabase Auth and inserts profile data
  /// into the profiles table with status 'pending' for admin approval.
  Future<String?> signUp({
    required String email,
    required String password,
    required String nome,
    required String cognome,
    required String genere,
    required DateTime dataDiNascita,
    required String branch,
    required String cellulare,
    required String indirizzo,
    required String cap,
    required String comune,
    required String provincia,
    // Dati opzionali per genitore/tutore
    String? nomeTutore,
    String? emailTutore,
    String? telefonoTutore,
    bool isEmergencyContact = false,
  }) async {
    try {
      // 1. Crea l'utente su Supabase Auth
      final res = await _supabase.auth.signUp(
        email: email,
        password: password,
      );

      final user = res.user;
      if (user == null)
        return "Errore sconosciuto: impossibile creare l'utente.";

      // 2. Inserisci i dati anagrafici nella tabella 'profiles'
      final profileData = await _supabase.from('profiles').insert({
        'id': user.id,
        'nome': nome,
        'cognome': cognome,
        'genere': genere,
        'data_di_nascita': dataDiNascita.toIso8601String(),
        'email': email,
        'telefono': cellulare,
        'indirizzo': indirizzo,
        'cap': cap,
        'comune': comune,
        'provincia': provincia,
        'branch': branch,
        'role': 'socio', // Role default, verrà confermato/modificato dal Capo
        'status': 'pending', // In attesa di approvazione da un capo
      }).select();

      if (profileData.isEmpty) {
        return 'Errore: il profilo non è stato salvato nel database. Potrebbe essere un blocco dei permessi (RLS) su Supabase.';
      }

      // 3. Se ci sono dati del genitore/tutore, inseriscili in 'parents_contacts'
      if (nomeTutore != null &&
          nomeTutore.isNotEmpty &&
          telefonoTutore != null &&
          telefonoTutore.isNotEmpty) {
        await _supabase.from('parents_contacts').insert({
          'profile_id': user.id,
          'nome': nomeTutore,
          'email': emailTutore,
          'telefono': telefonoTutore,
          'is_emergency_contact': isEmergencyContact,
        });
      }

      return null;
    } on AuthException catch (e) {
      // Debug logging for development - print statements are ignored in release builds.
      // ignore: avoid_print
      if (kDebugMode) {
        print('Errore Auth: ${e.message}');
      }
      return e.message;
    } on Exception catch (e) {
      // Debug logging for development - print statements are ignored in release builds.
      // ignore: avoid_print
      if (kDebugMode) {
        print('Errore durante la registrazione: $e');
      }
      return e.toString();
    }
  }

  /// Signs in a user with the provided email and password.
  Future<bool> signIn({required String email, required String password}) async {
    try {
      final res = await _supabase.auth.signInWithPassword(
        email: email,
        password: password,
      );
      return res.user != null;
    } on AuthException catch (e) {
      // Debug logging for development - print statements are ignored in release builds.
      // ignore: avoid_print
      if (kDebugMode) {
        print('Errore durante il login: ${e.message}');
      }
      return false;
    } on Exception catch (e) {
      // Debug logging for development - print statements are ignored in release builds.
      // ignore: avoid_print
      if (kDebugMode) {
        print('Errore durante il login: $e');
      }
      return false;
    }
  }

  /// Signs out the current user.
  Future<void> signOut() async {
    await _supabase.auth.signOut();
  }

  /// Retrieves the user profile for the specified [userId].
  Future<Map<String, dynamic>?> getProfile(String userId) async {
    try {
      final data = await _supabase
          .from('profiles')
          .select()
          .eq('id', userId)
          .maybeSingle();

      return data;
    } on AuthException catch (e) {
      // Debug logging for development - print statements are ignored in release builds.
      // ignore: avoid_print
      if (kDebugMode) {
        print('Errore durante il recupero del profilo: $e');
      }
      return null;
    } on Exception catch (e) {
      // Debug logging for development - print statements are ignored in release builds.
      // ignore: avoid_print
      if (kDebugMode) {
        print('Errore durante il recupero del profilo: $e');
      }
      return null;
    }
  }
}
