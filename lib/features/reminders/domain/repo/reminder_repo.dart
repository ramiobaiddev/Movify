import 'package:movify/features/reminders/domain/entities/notification_prefs.dart';
import 'package:movify/features/reminders/domain/entities/reminder.dart';

abstract interface class ReminderRepo {
  /// Soonest release first.
  Future<List<Reminder>> getAll();

  /// Adds the reminder, or replaces the one with the same key.
  Future<void> save(Reminder reminder);

  Future<void> remove(String key);

  Future<NotificationPrefs> getPrefs();

  Future<void> savePrefs(NotificationPrefs prefs);
}
