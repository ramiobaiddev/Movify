import 'package:movify/features/reminders/domain/entities/notification_prefs.dart';
import 'package:movify/features/reminders/domain/entities/reminder.dart';

class FavoriteSyncState {
  const FavoriteSyncState({required this.at, required this.seriesIds});

  final DateTime at;
  final Set<int> seriesIds;
}

abstract interface class ReminderRepo {
  /// Soonest release first.
  Future<List<Reminder>> getAll();

  /// Adds the reminder, or replaces the one with the same key.
  Future<void> save(Reminder reminder);

  Future<void> remove(String key);

  Future<NotificationPrefs> getPrefs();

  /// Keys of automatic reminders the user removed, so they are not re-added.
  Future<Set<String>> getDismissed();

  Future<void> dismiss(String key);

  /// Lets a removed automatic reminder be created again.
  Future<void> undismiss(String key);

  /// When favorites last synced, and which series they covered.
  Future<FavoriteSyncState?> getSyncState();

  Future<void> saveSyncState(FavoriteSyncState state);

  Future<void> savePrefs(NotificationPrefs prefs);

  /// When the user last opened the Releases tab, if ever.
  Future<DateTime?> getReleasesLastSeen();

  Future<void> markReleasesSeen(DateTime at);
}
