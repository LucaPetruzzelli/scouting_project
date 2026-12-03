// Package imports:
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Project imports:
import 'package:scouting_app/features/events/models/event_model.dart';
import 'package:scouting_app/features/events/repositories/event_payments_repository.dart';

/// Provider for the event payments repository.
final eventPaymentsRepositoryProvider =
    Provider<EventPaymentsRepository>((ref) => EventPaymentsRepository());

/// Provider for event payments - accepts an event as parameter via family.
final eventPaymentsProvider = StateNotifierProvider.family<
    EventPaymentsNotifier, AsyncValue<Map<String, dynamic>>, EventModel>(
  (ref, event) => EventPaymentsNotifier(event.id, ref),
);

/// Notifier for event payments management.
class EventPaymentsNotifier
    extends StateNotifier<AsyncValue<Map<String, dynamic>>> {
  /// Creates an [EventPaymentsNotifier] with the provided event ID and ref.
  EventPaymentsNotifier(this.eventId, this.ref)
      : super(const AsyncValue.loading()) {
    _loadPayments();
  }

  /// The event ID to load payments for.
  final String eventId;

  /// The reference to the provider container, used to read other providers.
  final Ref ref;

  /// Loads payments data from the repository.
  Future<void> _loadPayments() async {
    try {
      final data = await ref
          .read(eventPaymentsRepositoryProvider)
          .getEventPayments(eventId);
      state = AsyncValue.data(data);
    } on Exception catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  /// Marks a user's attendance as present or absent.
  Future<void> markAttendance({
    required String userId,
    required bool present,
  }) async {
    // Implementation
  }

  /// Confirms a user's attendance with the specified status.
  Future<void> confirmAttendance({
    required String userId,
    required String status,
  }) async {
    // Implementation
  }
}
