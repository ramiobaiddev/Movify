import 'package:flutter/material.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/features/reminders/domain/entities/notification_prefs.dart';
import 'package:movify/features/reminders/domain/entities/reminder.dart';
import 'package:movify/features/reminders/presentation/core/reminder_timing.dart';
import 'package:movify/features/reminders/presentation/widgets/following_tage.dart';
import 'package:movify/features/reminders/presentation/widgets/reminder_poster.dart';
import 'package:movify/l10n/app_localizations.dart';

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
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(Radii.sm),
        side: BorderSide(color: colors.surfaceDivider.withValues(alpha: 0.45)),
      ),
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
                            reminderMeta(context, reminder),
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
                    Row(
                      children: [
                        Icon(
                          Icons.schedule_rounded,
                          size: 12,
                          color: colors.primary300,
                        ),
                        const SizedBox(width: Space.xsm),
                        Flexible(
                          child: Text(
                            reminderTimeLabel(
                              context,
                              reminder,
                              prefs,
                              now,
                              timeOnly: timeOnly,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: text.labelSmall?.copyWith(
                              color: colors.primary300,
                            ),
                          ),
                        ),
                      ],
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
