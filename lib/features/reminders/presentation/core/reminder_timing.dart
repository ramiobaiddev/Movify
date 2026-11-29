import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:movify/features/details/presentation/mappers/release_countdown.dart';
import 'package:movify/features/reminders/domain/entities/notification_prefs.dart';
import 'package:movify/features/reminders/domain/entities/reminder.dart';

/// `Tomorrow, 9:00 AM · in 1 day`, or `Wed, Nov 25, 9:00 AM · in 12 days`.
String reminderTiming(
  BuildContext context,
  Reminder reminder,
  NotificationPrefs prefs,
  DateTime now,
) {
  final fireAt = prefs.fireTimeFor(reminder.releaseDate);
  final time = TimeOfDay.fromDateTime(fireAt).format(context);
  final day = switch (daysUntil(fireAt, now)) {
    'today' => 'Today',
    'tomorrow' => 'Tomorrow',
    _ => DateFormat('EEE, MMM d').format(fireAt),
  };

  return '$day, $time · ${daysUntil(reminder.releaseDate, now)}';
}
