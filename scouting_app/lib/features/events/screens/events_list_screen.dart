// Package imports:
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Arguments for the [EventsListScreen].
class EventsListScreenArgs {
  /// Creates an [EventsListScreenArgs] with the specified filter.
  const EventsListScreenArgs({
    required this.filter, // 'all', 'upcoming', 'past'
  });

  /// The filter to apply ('all', 'upcoming', 'past').
  final String filter;
}

/// Screen displaying the list of events.
class EventsListScreen extends ConsumerStatefulWidget {
  /// Creates an [EventsListScreen] widget.
  const EventsListScreen({super.key});

  @override
  ConsumerState<EventsListScreen> createState() => _EventsListScreenState();
}

class _EventsListScreenState extends ConsumerState<EventsListScreen> {
  // TODO(2024): Add screen state logic here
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
    // TODO(2024): Implement build method
    return const Scaffold(body: Center(child: Text('EventsListScreen')));
  }
}
