// Package imports:
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Project imports:
import 'package:scouting_app/features/events/models/event_model.dart';

/// Arguments for the event groups screen.
class EventGroupsScreenArgs {
  /// Creates an [EventGroupsScreenArgs] with the specified parameters.
  const EventGroupsScreenArgs({
    required this.eventId,
    required this.draftEvent,
  });

  /// The ID of the event.
  final String eventId;

  /// The draft event model.
  final EventModel draftEvent;
}

/// Screen for managing event groups and sub-groups.
class EventGroupsScreen extends ConsumerStatefulWidget {
  /// Creates an [EventGroupsScreen] widget.
  const EventGroupsScreen({
    required this.draftEvent,
    super.key,
  });

  /// The draft event to manage groups for.
  final EventModel draftEvent;

  @override
  ConsumerState<EventGroupsScreen> createState() => _EventGroupsScreenState();
}

class _EventGroupsScreenState extends ConsumerState<EventGroupsScreen> {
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
    return const Scaffold(body: Center(child: Text('EventGroupsScreen')));
  }
}
