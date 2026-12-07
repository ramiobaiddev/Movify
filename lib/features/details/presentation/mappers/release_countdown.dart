import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/l10n/app_localizations.dart';

/// `today`, `tomorrow`, `in 12 days`.
String daysUntil(BuildContext context, DateTime date, DateTime today) {
  final l10n = AppLocalizations.of(context)!;
  final days = DateTime(
    date.year,
    date.month,
    date.day,
  ).difference(DateTime(today.year, today.month, today.day)).inDays;

  return switch (days) {
    <= 0 => l10n.today.toLowerCase(),
    1 => l10n.tomorrow.toLowerCase(),
    _ => l10n.inDays(days),
  };
}

/// `Releases Wed, Nov 25 · in 12 days`, `... · tomorrow`, `... · today`.
String releaseCountdown(
  BuildContext context,
  DateTime release,
  DateTime today,
) {
  final locale = Localizations.localeOf(context).languageCode;
  final date = DateFormat('EEE, MMM d', locale).format(release);

  return AppLocalizations.of(
    context,
  )!.releasesCountdown(date, daysUntil(context, release, today));
}
