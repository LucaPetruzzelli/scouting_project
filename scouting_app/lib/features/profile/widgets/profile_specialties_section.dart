// Package imports:
import 'package:flutter/material.dart';

/// A section displaying the user's specialties and skills.
class ProfileSpecialtiesSection extends StatelessWidget {
  /// Creates a [ProfileSpecialtiesSection] widget.
  const ProfileSpecialtiesSection({
    this.profile,
    super.key,
  });

  /// The profile data map.
  final Map<String, dynamic>? profile;

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text('ProfileSpecialtiesSection'),
    );
  }
}
