import 'package:hive/hive.dart';
import 'package:movify/core/storage/hive/hive_service.dart';
import 'package:movify/features/reminders/data/reminder_map.dart';
import 'package:movify/features/reminders/domain/entities/notification_prefs.dart';
import 'package:movify/features/reminders/domain/entities/reminder.dart';
import 'package:movify/features/reminders/domain/repo/reminder_repo.dart';

/// Reminders live in their own box, keyed by [Reminder.key]. The preferences
/// are one entry in the shared meta box.
class ReminderRepoImpl implements ReminderRepo {
  ReminderRepoImpl({
    Future<Box<dynamic>> Function()? openReminders,
    Future<Box<dynamic>> Function()? openMeta,
  }) : _openReminders = openReminders ?? HiveService.getRemindersBox,
       _openMeta = openMeta ?? HiveService.getMetaDataBox;

  static const _prefsKey = 'notification_prefs';

  final Future<Box<dynamic>> Function() _openReminders;
  final Future<Box<dynamic>> Function() _openMeta;

  @override
  Future<List<Reminder>> getAll() async {
    final box = await _openReminders();

    return box.values.map(reminderFromMap).whereType<Reminder>().toList()
      ..sort((a, b) => a.releaseDate.compareTo(b.releaseDate));
  }

  @override
  Future<void> save(Reminder reminder) async {
    final box = await _openReminders();
    await box.put(reminder.key, reminder.toMap());
  }

  @override
  Future<void> remove(String key) async {
    final box = await _openReminders();
    await box.delete(key);
  }

  @override
  Future<NotificationPrefs> getPrefs() async {
    final box = await _openMeta();

    return prefsFromMap(box.get(_prefsKey));
  }

  @override
  Future<void> savePrefs(NotificationPrefs prefs) async {
    final box = await _openMeta();
    await box.put(_prefsKey, prefs.toMap());
  }
}
