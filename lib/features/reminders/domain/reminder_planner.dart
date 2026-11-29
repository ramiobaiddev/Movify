import 'package:movify/features/reminders/domain/entities/notification_prefs.dart';
import 'package:movify/features/reminders/domain/entities/reminder.dart';
import 'package:movify/features/reminders/domain/entities/reminder_slot.dart';

/// The whole schedule, from scratch: one slot per distinct fire time, oldest
/// first. Reminders whose time has passed get no slot.
List<ReminderSlot> planSlots({
  required Iterable<Reminder> reminders,
  required NotificationPrefs prefs,
  required DateTime now,
}) {
  final byTime = <DateTime, List<Reminder>>{};
  for (final reminder in reminders) {
    final fireAt = prefs.fireTimeFor(reminder.releaseDate);
    if (fireAt.isAfter(now)) {
      byTime.putIfAbsent(fireAt, () => []).add(reminder);
    }
  }

  return byTime.entries
      .map(
        (entry) => ReminderSlot(
          fireAt: entry.key,
          reminders: entry.value,
          daysAhead: prefs.remindWhen.daysBefore,
        ),
      )
      .toList()
    ..sort((a, b) => a.fireAt.compareTo(b.fireAt));
}
