import 'package:equatable/equatable.dart';
import 'package:movify/features/reminders/domain/entities/notification_prefs.dart';
import 'package:movify/features/reminders/domain/entities/reminder.dart';

class ReminderState extends Equatable {
  const ReminderState({
    this.reminders = const [],
    this.prefs = const NotificationPrefs(),
    this.releasesLastSeen,
    this.unseenReleases = 0,
    this.isLoading = false,
  });

  /// Soonest release first.
  final List<Reminder> reminders;
  final NotificationPrefs prefs;

  /// When the Releases tab was last opened, if ever.
  final DateTime? releasesLastSeen;

  /// Releases that arrived since [releasesLastSeen]: the number on the bell.
  final int unseenReleases;

  /// True until the saved reminders have been read once.
  final bool isLoading;

  bool has(String key) => reminders.any((r) => r.key == key);

  @override
  List<Object?> get props => [
    reminders,
    prefs,
    releasesLastSeen,
    unseenReleases,
    isLoading,
  ];
}
