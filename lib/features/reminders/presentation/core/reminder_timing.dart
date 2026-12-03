import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:movify/core/utils/enums/content_type.dart';
import 'package:movify/features/reminders/domain/entities/notification_prefs.dart';
import 'package:movify/features/reminders/domain/entities/reminder.dart';
import 'package:movify/l10n/app_localizations.dart';
import 'package:movify/l10n/app_localizations.dart';

/// `Movie`, `Series` or `Series · Episode S2 E5`.
String reminderMeta(BuildContext context, Reminder reminder) {
  final local = AppLocalizations.of(context)!;
  if (reminder.isEpisode) {
    return local.episodeType(
      reminder.seasonNumber.toString(),
      reminder.episodeNumber.toString(),
    );
  }

  return reminder.contentType == ContentType.movies
      ? local.movieType
      : local.seriesType;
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
  final local = AppLocalizations.of(context)!;
  if (reminder.isOut(now)) {
    return local.outOnDate(
      DateFormat('MMM d', local.localeName).format(reminder.releaseDate),
    );
  }
  final fireAt = prefs.fireTimeFor(reminder.releaseDate);
  final releasesToday = !reminder.releaseDate.isAfter(
    DateTime(now.year, now.month, now.day),
  );
  if (releasesToday && !fireAt.isAfter(now)) {
    return local.outToday;
  }
  final time = TimeOfDay.fromDateTime(fireAt).format(context);

  return timeOnly ? time : '${DateFormat('MMM d', local.localeName).format(fireAt)}, $time';
}
