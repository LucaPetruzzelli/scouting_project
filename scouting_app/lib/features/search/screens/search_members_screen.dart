// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Screen for searching members in the scouting app.
class SearchMembersScreen extends ConsumerStatefulWidget {
  /// Creates a [SearchMembersScreen] for member search functionality.
  const SearchMembersScreen({super.key});

  @override
  ConsumerState<SearchMembersScreen> createState() =>
      _SearchMembersScreenState();
}

class _SearchMembersScreenState extends ConsumerState<SearchMembersScreen> {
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
    return const Scaffold(body: Center(child: Text('SearchMembersScreen')));
  }
}
