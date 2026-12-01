import 'package:equatable/equatable.dart';
import 'package:movify/features/reminders/domain/entities/reminder.dart';

/// One notification: a single release and the moment it fires. Each release
/// gets its own, so a tap opens exactly that title.
class ReminderSlot extends Equatable {
  const ReminderSlot({
    required this.fireAt,
    required this.reminder,
    required this.daysAhead,
  });

  final DateTime fireAt;
  final Reminder reminder;

  /// 0 when the release is out today, 1 when it is out tomorrow.
  final int daysAhead;

  /// Stable per release, so rebuilding the schedule replaces the same
  /// notification instead of adding another. FNV-1a over the key, kept to 31
  /// bits for the platform's int id.
  int get notificationId {
    var hash = 0x811c9dc5;
    for (final unit in reminder.key.codeUnits) {
      hash = ((hash ^ unit) * 0x01000193) & 0x7fffffff;
    }

    return hash;
  }

  @override
  List<Object?> get props => [fireAt, reminder, daysAhead];
}
