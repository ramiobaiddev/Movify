import 'package:movify/features/reminders/domain/entities/notification_prefs.dart';
import 'package:movify/features/reminders/domain/entities/reminder.dart';
import 'package:movify/features/reminders/domain/entities/reminder_slot.dart';

/// The whole schedule, from scratch: one slot per reminder, soonest first.
/// Reminders whose time has passed get no slot. Only the soonest [limit] are
/// kept, under iOS's cap of 64 pending notifications.
List<ReminderSlot> planSlots({
  required Iterable<Reminder> reminders,
  required NotificationPrefs prefs,
  required DateTime now,
  int limit = 60,
}) {
  final slots = [
    for (final reminder in reminders)
      if (prefs.fireTimeFor(reminder.releaseDate).isAfter(now))
        ReminderSlot(
          fireAt: prefs.fireTimeFor(reminder.releaseDate),
          reminder: reminder,
          daysAhead: prefs.remindWhen.daysBefore,
        ),
  ]..sort((a, b) => a.fireAt.compareTo(b.fireAt));

  return slots.take(limit).toList();
}
