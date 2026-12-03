// Package imports:
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Project imports:
import 'package:scouting_app/features/events/models/event_model.dart';

/// Arguments for the event logistics screen.
class EventLogisticsScreenArgs {
  /// Creates an [EventLogisticsScreenArgs] with the specified parameters.
  const EventLogisticsScreenArgs({
    required this.eventId,
    required this.event,
  });

  /// The ID of the event.
  final String eventId;

  /// The event model.
  final EventModel event;
}

/// Screen for managing event logistics.
class EventLogisticsScreen extends ConsumerStatefulWidget {
  /// Creates an [EventLogisticsScreen] widget.
  const EventLogisticsScreen({
    required this.event,
    super.key,
  });

  /// The event to manage logistics for.
  final EventModel event;

  @override
  ConsumerState<EventLogisticsScreen> createState() =>
      _EventLogisticsScreenState();
}

class _EventLogisticsScreenState extends ConsumerState<EventLogisticsScreen> {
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
    return const Scaffold(body: Center(child: Text('EventLogisticsScreen')));
  }
}
