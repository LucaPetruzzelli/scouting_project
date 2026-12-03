// Package imports:
import 'package:flutter/material.dart';

/// A section displaying the user's campetti (credits/achievements).
class ProfileCampettiSection extends StatelessWidget {
  /// Creates a [ProfileCampettiSection] widget.
  const ProfileCampettiSection({
    this.profile,
    super.key,
  });

  /// The profile data map.
  final Map<String, dynamic>? profile;

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text('ProfileCampettiSection'),
    );
  }
}
