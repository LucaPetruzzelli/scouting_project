// Package imports:
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Project imports:
import 'package:scouting_app/features/events/models/event_model.dart';

/// Arguments for the event payments screen.
class EventPaymentsScreenArgs {
  /// Creates an [EventPaymentsScreenArgs] with the specified parameters.
  const EventPaymentsScreenArgs({
    required this.eventId,
    required this.event,
  });

  /// The ID of the event.
  final String eventId;

  /// The event model.
  final EventModel event;
}

/// Screen for managing event payments.
class EventPaymentsScreen extends ConsumerStatefulWidget {
  /// Creates an [EventPaymentsScreen] widget.
  const EventPaymentsScreen({
    required this.event,
    super.key,
  });

  /// The event to manage payments for.
  final EventModel event;

  @override
  ConsumerState<EventPaymentsScreen> createState() =>
      _EventPaymentsScreenState();
}

class _EventPaymentsScreenState extends ConsumerState<EventPaymentsScreen> {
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
    return const Scaffold(body: Center(child: Text('EventPaymentsScreen')));
  }
}
