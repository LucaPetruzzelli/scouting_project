// Package imports:
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// A placeholder screen for viewing socio archive detail.
class SocioArchiveDetailScreen extends ConsumerStatefulWidget {
  /// Creates a [SocioArchiveDetailScreen] for viewing a profile's archive details.
  const SocioArchiveDetailScreen({
    required this.annoInizio,
    required this.profileId,
    super.key,
  });

  /// The starting year of the fiscal year.
  final int annoInizio;

  /// The ID of the profile to view.
  final String profileId;

  @override
  ConsumerState<SocioArchiveDetailScreen> createState() =>
      _SocioArchiveDetailScreenState();
}

class _SocioArchiveDetailScreenState
    extends ConsumerState<SocioArchiveDetailScreen> {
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
    return const Scaffold(
        body: Center(child: Text('SocioArchiveDetailScreen')),
      );
  }
}
