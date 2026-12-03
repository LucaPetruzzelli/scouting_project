// Package imports:
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Screen for the first step of user registration.
///
/// Displays the initial registration form collecting basic user information.
class RegistrationStep1Screen extends ConsumerStatefulWidget {
  /// Creates a [RegistrationStep1Screen] widget.
  const RegistrationStep1Screen({super.key});

  @override
  ConsumerState<RegistrationStep1Screen> createState() =>
      _RegistrationStep1ScreenState();
}

class _RegistrationStep1ScreenState
    extends ConsumerState<RegistrationStep1Screen> {
  // TODO(2024): Add screen state logic here.
  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // TODO(2024): Implement build method.
    return const Scaffold(body: Center(child: Text('RegistrationStep1Screen')));
  }
}
