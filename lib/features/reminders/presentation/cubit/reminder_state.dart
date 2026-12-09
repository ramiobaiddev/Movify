import 'package:equatable/equatable.dart';
import 'package:movify/features/reminders/domain/entities/notification_prefs.dart';
import 'package:movify/features/reminders/domain/entities/reminder.dart';

class ReminderState extends Equatable {
  const ReminderState({
    this.reminders = const [],
    this.prefs = const NotificationPrefs(),
  });

  /// Soonest release first.
  final List<Reminder> reminders;
  final NotificationPrefs prefs;

  bool has(String key) => reminders.any((r) => r.key == key);

  @override
  List<Object?> get props => [reminders, prefs];
}
