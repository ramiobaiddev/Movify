import 'package:flutter/material.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/core/utils/enums/content_type.dart';
import 'package:movify/features/reminders/domain/entities/reminder.dart';

/// Small coloured label under a reminder's title: Episode s2 . E5, Movie
/// release, Series release or released.
class ReminderBadge extends StatelessWidget {
  const ReminderBadge({super.key, required this.reminder, required this.isOut});

  final Reminder reminder;
  final bool isOut;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    final (label, color) = isOut
        ? ('Released', colors.textContrast)
        : reminder.isEpisode
        ? ('Episode S${reminder.seasonNumber} . E${reminder.episodeNumber}', colors.primary300)
        : reminder.contentType == ContentType.movies
        ? ('Movie release', colors.surfaceSuccess)
        : ('Series release', colors.statusWarning);

    return DecoratedBox(
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(Radii.sm),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: Space.sm),
        child: Text(
          label,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(color: color),
        ),
      ),
    );
  }
}
