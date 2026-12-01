import 'package:equatable/equatable.dart';
import 'package:movify/features/reminders/domain/entities/reminder.dart';

/// Reminders that fire at the same moment. They share one notification, so
/// none can overwrite or hide another.
class ReminderSlot extends Equatable {
  const ReminderSlot({
    required this.fireAt,
    required this.reminders,
    required this.daysAhead,
  });

  final DateTime fireAt;
  final List<Reminder> reminders;

  /// 0 when the releases are out today, 1 when they are out tomorrow.
  final int daysAhead;

  /// Stable per fire minute, so rebuilding the schedule replaces the same
  /// notification instead of adding another.
  int get notificationId => fireAt.millisecondsSinceEpoch ~/ Duration.millisecondsPerMinute;

  @override
  List<Object?> get props => [fireAt, reminders, daysAhead];
}
