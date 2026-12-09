import 'package:equatable/equatable.dart';

enum RemindWhen {
  onTheDay(0),
  dayBefore(1);

  const RemindWhen(this.daysBefore);

  final int daysBefore;
}

/// Notification settings (Figma "Notifications settings").
class NotificationPrefs extends Equatable {
  const NotificationPrefs({
    this.remindersEnabled = true,
    this.announcementsEnabled = true,
    this.favoritesEnabled = true,
    this.remindWhen = RemindWhen.onTheDay,
    this.hour = 9,
    this.minute = 0,
  });

  final bool remindersEnabled;
  final bool announcementsEnabled;

  /// Remind about new episodes of series in favorites.
  final bool favoritesEnabled;
  final RemindWhen remindWhen;

  /// Time of day for every reminder, 24-hour.
  final int hour;
  final int minute;

  /// When the reminder for a [release] date fires.
  DateTime fireTimeFor(DateTime release) => DateTime(
    release.year,
    release.month,
    release.day - remindWhen.daysBefore,
    hour,
    minute,
  );

  NotificationPrefs copyWith({
    bool? remindersEnabled,
    bool? announcementsEnabled,
    bool? favoritesEnabled,
    RemindWhen? remindWhen,
    int? hour,
    int? minute,
  }) => NotificationPrefs(
    remindersEnabled: remindersEnabled ?? this.remindersEnabled,
    announcementsEnabled: announcementsEnabled ?? this.announcementsEnabled,
    favoritesEnabled: favoritesEnabled ?? this.favoritesEnabled,
    remindWhen: remindWhen ?? this.remindWhen,
    hour: hour ?? this.hour,
    minute: minute ?? this.minute,
  );

  @override
  List<Object?> get props => [
    remindersEnabled,
    announcementsEnabled,
    favoritesEnabled,
    remindWhen,
    hour,
    minute,
  ];
}
