import 'package:flutter/material.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/features/reminders/domain/entities/notification_prefs.dart';
import 'package:movify/features/reminders/domain/entities/reminder.dart';
import 'package:movify/features/reminders/presentation/core/reminder_timing.dart';
import 'package:movify/features/reminders/presentation/widgets/reminder_poster.dart';

/// One reminder row (Figma "Reminder row"): poster, title, what it is, a
/// Following tag for automatic reminders, and when it fires.
class ReminderTile extends StatelessWidget {
  const ReminderTile({
    super.key,
    required this.reminder,
    required this.prefs,
    required this.now,
    required this.onTap,
    this.timeOnly = false,
  });

  final Reminder reminder;
  final NotificationPrefs prefs;
  final DateTime now;
  final VoidCallback onTap;

  /// The section header already gives the day.
  final bool timeOnly;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final text = Theme.of(context).textTheme;

    return Material(
      color: colors.surfaceProfileRow,
      borderRadius: BorderRadius.circular(Radii.sm),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(Space.sm),
          child: Row(
            children: [
              ReminderPoster(posterPath: reminder.posterPath),
              const SizedBox(width: Space.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      reminder.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: text.titleSmall,
                    ),
                    const SizedBox(height: Space.xsm),
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            reminderMeta(reminder),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: text.labelSmall?.copyWith(
                              color: colors.textContrast,
                            ),
                          ),
                        ),
                        if (reminder.auto) ...[
                          const SizedBox(width: Space.sm),
                          const FollowingTag(),
                        ],
                      ],
                    ),
                    const SizedBox(height: Space.xsm),
                    Text(
                      reminderTimeLabel(
                        context,
                        reminder,
                        prefs,
                        now,
                        timeOnly: timeOnly,
                      ),
                      style: text.labelSmall?.copyWith(color: colors.primary300),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Neutral chip on reminders made by following a favorite series.
class FollowingTag extends StatelessWidget {
  const FollowingTag({super.key});

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      color: context.colors.surfaceContainerTonal,
      borderRadius: BorderRadius.circular(Radii.sm),
    ),
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: Space.sm),
      child: Text('Following', style: Theme.of(context).textTheme.labelSmall),
    ),
  );
}
