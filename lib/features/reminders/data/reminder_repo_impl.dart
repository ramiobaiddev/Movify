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
  static const _dismissedKey = 'reminders_dismissed';
  static const _syncKey = 'reminders_favorites_sync';
  static const _releasesSeenKey = 'releases_last_seen';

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

  @override
  Future<Set<String>> getDismissed() async {
    final box = await _openMeta();
    final raw = box.get(_dismissedKey);

    return raw is List ? raw.whereType<String>().toSet() : {};
  }

  @override
  Future<void> dismiss(String key) async {
    final box = await _openMeta();
    await box.put(_dismissedKey, {...await getDismissed(), key}.toList());
  }

  @override
  Future<void> undismiss(String key) async {
    final dismissed = await getDismissed();
    if (dismissed.remove(key)) {
      final box = await _openMeta();
      await box.put(_dismissedKey, dismissed.toList());
    }
  }

  @override
  Future<FavoriteSyncState?> getSyncState() async {
    final box = await _openMeta();
    final raw = box.get(_syncKey);
    if (raw is! Map || raw['at'] is! int || raw['ids'] is! List) {
      return null;
    }

    return FavoriteSyncState(
      at: DateTime.fromMillisecondsSinceEpoch(raw['at'] as int),
      seriesIds: (raw['ids'] as List).whereType<int>().toSet(),
    );
  }

  @override
  Future<void> saveSyncState(FavoriteSyncState state) async {
    final box = await _openMeta();
    await box.put(_syncKey, {
      'at': state.at.millisecondsSinceEpoch,
      'ids': state.seriesIds.toList(),
    });
  }

  @override
  Future<DateTime?> getReleasesLastSeen() async {
    final box = await _openMeta();
    final millis = box.get(_releasesSeenKey);

    return millis is int ? DateTime.fromMillisecondsSinceEpoch(millis) : null;
  }

  @override
  Future<void> markReleasesSeen(DateTime at) async {
    final box = await _openMeta();
    await box.put(_releasesSeenKey, at.millisecondsSinceEpoch);
  }
}
