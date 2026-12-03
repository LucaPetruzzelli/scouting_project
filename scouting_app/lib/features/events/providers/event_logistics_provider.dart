// Package imports:

// Project imports:

/// Arguments for the event logistics provider.
class EventLogisticsProviderArgs {
  /// Creates an [EventLogisticsProviderArgs] with the specified event ID.
  const EventLogisticsProviderArgs({required this.eventId});

  /// The event ID to manage logistics for.
  final String eventId;
}
