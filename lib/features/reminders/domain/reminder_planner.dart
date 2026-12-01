import 'package:movify/features/reminders/domain/entities/notification_prefs.dart';
import 'package:movify/features/reminders/domain/entities/reminder.dart';
import 'package:movify/features/reminders/domain/entities/reminder_slot.dart';

/// The whole schedule, from scratch: one slot per distinct fire time, oldest
/// first. Reminders whose time has passed get no slot. Only the soonest
/// [limit] slots are kept, under iOS's cap of 64 pending notifications.
List<ReminderSlot> planSlots({
  required Iterable<Reminder> reminders,
  required NotificationPrefs prefs,
  required DateTime now,
  int limit = 60,
}) {
  final byTime = <DateTime, List<Reminder>>{};
  for (final reminder in reminders) {
    final fireAt = prefs.fireTimeFor(reminder.releaseDate);
    if (fireAt.isAfter(now)) {
      byTime.putIfAbsent(fireAt, () => []).add(reminder);
    }
  }

  final slots = byTime.entries
      .map(
        (entry) => ReminderSlot(
          fireAt: entry.key,
          reminders: entry.value,
          daysAhead: prefs.remindWhen.daysBefore,
        ),
      )
      .toList()
    ..sort((a, b) => a.fireAt.compareTo(b.fireAt));

  return slots.take(limit).toList();
}
