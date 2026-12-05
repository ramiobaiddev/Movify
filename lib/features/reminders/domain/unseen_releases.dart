import 'package:movify/features/reminders/domain/entities/notification_prefs.dart';
import 'package:movify/features/reminders/domain/entities/reminder.dart';

/// How many releases arrived after [lastSeen] (all of them when the Releases
/// tab was never opened). Only arrived releases count, not upcoming ones.
int countUnseenReleases({
  required Iterable<Reminder> reminders,
  required NotificationPrefs prefs,
  required DateTime now,
  DateTime? lastSeen,
}) => reminders.where((r) {
  final arrivedAt = r.arrivedAt(prefs);

  return !arrivedAt.isAfter(now) &&
      (lastSeen == null || arrivedAt.isAfter(lastSeen));
}).length;

/// The next moment a release arrives, or null when none is ahead of [now].
DateTime? nextArrival({
  required Iterable<Reminder> reminders,
  required NotificationPrefs prefs,
  required DateTime now,
}) {
  DateTime? next;
  for (final reminder in reminders) {
    final at = reminder.arrivedAt(prefs);
    if (at.isAfter(now) && (next == null || at.isBefore(next))) {
      next = at;
    }
  }

  return next;
}
