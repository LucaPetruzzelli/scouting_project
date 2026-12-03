// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:local_auth/local_auth.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Service for managing device-level security features.
///
/// Handles local PIN storage, biometric authentication, and MFA verification
/// for protecting sensitive user data like medical records and PDF signatures.
class SecurityService {
  static final LocalAuthentication _localAuth = LocalAuthentication();
  static const FlutterSecureStorage _secureStorage = FlutterSecureStorage();
  static const String _pinStorageKey = 'scouting_user_security_pin';

  /// Checks if the user has at least one 2FA/MFA factor verified on Supabase.
  ///
  /// Returns `true` if MFA is enabled and verified, `false` otherwise.
  static Future<bool> isMfaEnabled() async {
    final client = Supabase.instance.client;
    try {
      final res = await client.auth.mfa.listFactors();
      return res.all.any((factor) => factor.status == FactorStatus.verified);
    } on AuthException {
      return false;
    }
  }

  /// Sets the local 4 or 6 digit PIN (for parents, adult members, and leaders).
  ///
  /// Throws [ArgumentError] if the PIN length is not 4 or 6 digits.
  static Future<void> setLocalPin(String pin) async {
    if (pin.length != 4 && pin.length != 6) {
      throw ArgumentError('Il PIN deve essere di 4 o 6 cifre.');
    }
    await _secureStorage.write(key: _pinStorageKey, value: pin);
  }

  /// Checks if a local PIN has been set.
  ///
  /// Returns `true` if a PIN exists, `false` otherwise.
  static Future<bool> hasLocalPin() async {
    final pin = await _secureStorage.read(key: _pinStorageKey);
    return pin != null && pin.isNotEmpty;
  }

  /// Requests biometric or local PIN authentication before viewing/signing sensitive data.
  ///
  /// [context] - The build context for showing dialogs.
  /// [reason] - The localized reason to show in the biometric prompt.
  ///
  /// Falls back to PIN dialog if biometric authentication fails or is unavailable.
  static Future<bool> authenticateForSensitiveData(
    BuildContext context, {
    String reason =
        'Autenticati per accedere ai dati sensibili o firmare documenti',
  }) async {
    try {
      final canCheckBiometrics = await _localAuth.canCheckBiometrics;
      final isDeviceSupported = await _localAuth.isDeviceSupported();

      if (canCheckBiometrics && isDeviceSupported) {
        final didAuthenticate = await _localAuth.authenticate(
          localizedReason: reason,
          options: const AuthenticationOptions(
            stickyAuth: true,
          ),
        );
        if (didAuthenticate) return true;
      }
    } on Exception {
      // Fallback su PIN locale in caso di errore o assenza di biometria
    }

    if (!context.mounted) return false;
    final result = await _showPinDialog(context);
    return result;
  }

  /// Shows a dialog for PIN entry or creation.
  static Future<bool> _showPinDialog(BuildContext context) async {
    final savedPin = await _secureStorage.read(key: _pinStorageKey);
    final controller = TextEditingController();
    final isCreatingPin = savedPin == null;

    if (!context.mounted) return false;

    final result = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        title: Row(
          children: [
            Icon(Icons.lock_outline, color: Theme.of(ctx).colorScheme.primary),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                isCreatingPin
                    ? 'Configura PIN di Sicurezza'
                    : 'Inserisci PIN di Sicurezza',
                style:
                    const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              isCreatingPin
                  ? 'Imposta un PIN di 4 o 6 cifre per proteggere i dati medici e firmare i PDF in-app.'
                  : 'Inserisci il tuo PIN locale di 4 o 6 cifre per proseguire.',
            ),
            const SizedBox(height: 16),
            TextField(
              controller: controller,
              keyboardType: TextInputType.number,
              obscureText: true,
              maxLength: 6,
              decoration: const InputDecoration(
                labelText: 'PIN (4 o 6 cifre)',
                prefixIcon: Icon(Icons.pin_outlined),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Annulla'),
          ),
          FilledButton(
            onPressed: () async {
              final input = controller.text.trim();
              if (isCreatingPin) {
                if (input.length == 4 || input.length == 6) {
                  await setLocalPin(input);
                  if (ctx.mounted) Navigator.of(ctx).pop(true);
                }
              } else if (input == savedPin) {
                Navigator.of(ctx).pop(true);
              } else {
                ScaffoldMessenger.of(ctx).showSnackBar(
                  const SnackBar(content: Text('PIN errato. Riprova.')),
                );
              }
            },
            child: Text(isCreatingPin ? 'Salva e Accedi' : 'Sblocca'),
          ),
        ],
      ),
    );

    return result ?? false;
  }
}
