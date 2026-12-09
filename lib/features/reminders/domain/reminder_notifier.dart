import 'package:movify/features/reminders/domain/entities/reminder_slot.dart';

/// Puts reminders on the device's notification schedule.
abstract interface class ReminderNotifier {
  /// Replaces every previously scheduled reminder with [slots].
  Future<void> schedule(List<ReminderSlot> slots);

  Future<void> cancelAll();
}
