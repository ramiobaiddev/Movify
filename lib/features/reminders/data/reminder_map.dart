import 'package:movify/core/utils/enums/content_type.dart';
import 'package:movify/features/reminders/domain/entities/notification_prefs.dart';
import 'package:movify/features/reminders/domain/entities/reminder.dart';

/// Stored as plain maps, so the Hive boxes need no generated adapters.
extension ReminderToMap on Reminder {
  Map<String, Object?> toMap() => {
    'id': id,
    'type': contentType.name,
    'title': title,
    'poster': posterPath,
    'backdrop': backdropPath,
    'release': releaseDate.millisecondsSinceEpoch,
    'season': seasonNumber,
    'episode': episodeNumber,
    'auto': auto,
  };
}

/// Null when the map is not a valid reminder, so one bad record never breaks
/// the list.
Reminder? reminderFromMap(Object? raw) {
  if (raw is! Map) {
    return null;
  }

  final id = raw['id'];
  final title = raw['title'];
  final poster = raw['poster'];
  final release = raw['release'];
  final type = ContentType.values.asNameMap()[raw['type']];
  if (id is! int ||
      title is! String ||
      poster is! String ||
      release is! int ||
      type == null) {
    return null;
  }

  final backdrop = raw['backdrop'];
  final season = raw['season'];
  final episode = raw['episode'];
  final auto = raw['auto'];

  return Reminder(
    id: id,
    contentType: type,
    title: title,
    posterPath: poster,
    backdropPath: backdrop is String ? backdrop : null,
    releaseDate: DateTime.fromMillisecondsSinceEpoch(release),
    seasonNumber: season is int ? season : null,
    episodeNumber: episode is int ? episode : null,
    auto: auto is bool && auto,
  );
}

extension PrefsToMap on NotificationPrefs {
  Map<String, Object?> toMap() => {
    'reminders': remindersEnabled,
    'announcements': announcementsEnabled,
    'favorites': favoritesEnabled,
    'when': remindWhen.name,
    'hour': hour,
    'minute': minute,
  };
}

/// Missing or invalid fields fall back to the defaults.
NotificationPrefs prefsFromMap(Object? raw) {
  if (raw is! Map) {
    return const NotificationPrefs();
  }

  const defaults = NotificationPrefs();
  final reminders = raw['reminders'];
  final announcements = raw['announcements'];
  final favorites = raw['favorites'];
  final hour = raw['hour'];
  final minute = raw['minute'];

  return NotificationPrefs(
    remindersEnabled: reminders is bool ? reminders : defaults.remindersEnabled,
    announcementsEnabled: announcements is bool
        ? announcements
        : defaults.announcementsEnabled,
    favoritesEnabled: favorites is bool ? favorites : defaults.favoritesEnabled,
    remindWhen: RemindWhen.values.asNameMap()[raw['when']] ?? defaults.remindWhen,
    hour: hour is int && hour >= 0 && hour < 24 ? hour : defaults.hour,
    minute: minute is int && minute >= 0 && minute < 60
        ? minute
        : defaults.minute,
  );
}
