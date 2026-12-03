// Package imports:
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Project imports:
import 'package:scouting_app/features/events/models/event_model.dart';

/// Arguments for the events provider.
class EventsProviderArgs {
  /// Creates an [EventsProviderArgs] with the specified filter.
  const EventsProviderArgs({required this.filter});

  /// Filter type: 'all', 'upcoming', or 'past'.
  final String filter;
}

/// Provider for managing events.
final eventsProvider = StateNotifierProvider<EventsNotifier, List<EventModel>>(
  EventsNotifier.new,
);

/// Notifier for events state management.
class EventsNotifier extends StateNotifier<List<EventModel>> {
  /// Creates an [EventsNotifier] with the provided ref.
  EventsNotifier(this.ref) : super([]);

  /// The reference to the provider container, used to read other providers.
  final Ref ref;

  /// Creates a new event.
  Future<void> createEvent(EventModel event) async {
    // Implementation
  }

  /// Updates an existing event.
  Future<void> updateEvent(EventModel event) async {
    // Implementation
  }

  /// Deletes an event by its ID.
  Future<void> deleteEvent(String eventId) async {
    // Implementation
  }
}
