import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:movify/core/utils/enums/content_type.dart';
import 'package:movify/features/reminders/domain/entities/notification_prefs.dart';
import 'package:movify/features/reminders/domain/entities/reminder.dart';

/// `Movie`, `Series` or `Series · Episode S2 E5`.
String reminderMeta(Reminder reminder) {
  if (reminder.isEpisode) {
    return 'Series · Episode S${reminder.seasonNumber} E${reminder.episodeNumber}';
  }

  return reminder.contentType == ContentType.movies ? 'Movie' : 'Series';
}

/// When the reminder fires: `9:00 AM` when the section header already gives
/// the day, otherwise `Dec 18, 9:00 AM`. A release that is out says `Out Nov 21`,
/// or `Out today` once its time has passed on the release day.
String reminderTimeLabel(
  BuildContext context,
  Reminder reminder,
  NotificationPrefs prefs,
  DateTime now, {
  bool timeOnly = false,
}) {
  if (reminder.isOut(now)) {
    return 'Out ${DateFormat('MMM d').format(reminder.releaseDate)}';
  }
  final fireAt = prefs.fireTimeFor(reminder.releaseDate);
  final releasesToday = !reminder.releaseDate.isAfter(
    DateTime(now.year, now.month, now.day),
  );
  if (releasesToday && !fireAt.isAfter(now)) {
    return 'Out today';
  }
  final time = TimeOfDay.fromDateTime(fireAt).format(context);

  return timeOnly ? time : '${DateFormat('MMM d').format(fireAt)}, $time';
}
