import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/features/reminders/domain/entities/notification_prefs.dart';
import 'package:movify/features/reminders/domain/entities/reminder.dart';
import 'package:movify/features/reminders/presentation/core/coming_up_groups.dart';
import 'package:movify/features/reminders/presentation/widgets/reminder_tile.dart';
import 'package:movify/features/reminders/presentation/widgets/series_group_tile.dart';
import 'package:movify/l10n/app_localizations.dart';
import 'package:movify/shared/presentation/widgets/swipe_to_remove.dart';

/// A date header (`Tomorrow · Wed, Dec 2`) and the rows under it.
class ComingUpSectionView extends StatelessWidget {
  const ComingUpSectionView({
    super.key,
    required this.section,
    required this.prefs,
    required this.now,
    required this.onOpen,
    required this.onRemove,
  });

  final ComingUpSection section;
  final NotificationPrefs prefs;
  final DateTime now;
  final ValueChanged<Reminder> onOpen;
  final ValueChanged<Reminder> onRemove;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final text = Theme.of(context).textTheme;
    final local = AppLocalizations.of(context)!;
    final isToday = section.bucket == DateBucket.today;
    final dayIsKnown =
        (isToday || section.bucket == DateBucket.tomorrow) &&
        prefs.remindWhen.daysBefore == 0;

    return Padding(
      padding: const EdgeInsets.only(bottom: Space.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: Space.sm),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  _label(local, section.bucket),
                  style: text.labelLarge?.copyWith(
                    color: isToday ? colors.primary300 : colors.textContrast,
                  ),
                ),
                Text(
                  _dates(local, section),
                  style: text.labelSmall?.copyWith(color: colors.textContrast),
                ),
              ],
            ),
          ),
          for (final entry in section.entries)
            switch (entry) {
              SingleEntry(:final reminder) => SwipeToRemove(
                key: ValueKey(reminder.key),
                id: reminder.key,
                onRemove: () => onRemove(reminder),
                child: ReminderTile(
                  reminder: reminder,
                  prefs: prefs,
                  now: now,
                  timeOnly: dayIsKnown,
                  onTap: () => onOpen(reminder),
                ),
              ),
              SeriesEntry(:final episodes) => SeriesGroupTile(
                key: ValueKey('series-${episodes.first.id}'),
                episodes: episodes,
                prefs: prefs,
                now: now,
                timeOnly: dayIsKnown,
                onOpen: onOpen,
                onRemove: onRemove,
              ),
            },
        ],
      ),
    );
  }
}

String _label(AppLocalizations local, DateBucket bucket) => switch (bucket) {
  DateBucket.today => local.today,
  DateBucket.tomorrow => local.tomorrow,
  DateBucket.thisWeek => local.thisWeek,
  DateBucket.later => local.later,
};

String _dates(AppLocalizations local, ComingUpSection section) {
  final first = section.entries.first.date;
  final last = section.entries.last.date;

  return switch (section.bucket) {
    DateBucket.today || DateBucket.tomorrow => DateFormat(
      'EEE, MMM d',
      local.localeName,
    ).format(first),
    DateBucket.thisWeek =>
      first == last
          ? DateFormat('MMM d', local.localeName).format(first)
          : '${DateFormat('MMM d', local.localeName).format(first)} – ${DateFormat('MMM d', local.localeName).format(last)}',
    DateBucket.later =>
      first.month == last.month && first.year == last.year
          ? DateFormat('MMMM', local.localeName).format(first)
          : '${DateFormat('MMMM', local.localeName).format(first)} – ${DateFormat('MMMM', local.localeName).format(last)}',
  };
}
