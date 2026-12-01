import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/core/network/api/services/tmdb/tmdb_image_size.dart';
import 'package:movify/features/reminders/domain/entities/notification_prefs.dart';
import 'package:movify/features/reminders/domain/entities/reminder.dart';
import 'package:movify/features/reminders/presentation/core/reminder_timing.dart';
import 'package:movify/features/reminders/presentation/widgets/reminder_badge.dart';

/// One row of Coming up for you (Figma "reminder list tile"): poster, title,
/// badge, when it fires, and a bell that clears the reminder.
class ReminderTile extends StatelessWidget {
  const ReminderTile({
    super.key,
    required this.reminder,
    required this.prefs,
    required this.now,
    required this.onTap,
    required this.onClear,
  });

  final Reminder reminder;
  final NotificationPrefs prefs;
  final DateTime now;
  final VoidCallback onTap;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final text = Theme.of(context).textTheme;
    final isOut = reminder.isOut(now);

    return InkWell(
      onTap: onTap,
      child: DecoratedBox(
        decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: colors.surfaceDivider)),
        ),
        child: Padding(
          padding: const EdgeInsets.all(Space.sm),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(Radii.sm),
                child: SizedBox(
                  width: 52,
                  height: 78,
                  child: ColoredBox(
                    color: colors.surfacePlaceholderImage,
                    child: reminder.posterPath.isEmpty
                        ? null
                        : CachedNetworkImage(
                            imageUrl: tmdbImageSize(
                              TmdbImageSize.w154,
                              reminder.posterPath,
                            ),
                            fit: BoxFit.cover,
                            errorWidget: (_, _, _) => const SizedBox.shrink(),
                          ),
                  ),
                ),
              ),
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
                    ReminderBadge(reminder: reminder, isOut: isOut),
                    const SizedBox(height: Space.xsm),
                    Text(
                      isOut
                          ? 'Tap to open details'
                          : reminderTiming(context, reminder, prefs, now),
                      style: text.labelSmall?.copyWith(
                        color: colors.textContrast,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                tooltip: 'Remove reminder',
                onPressed: onClear,
                icon: Icon(
                  Icons.notifications_active_outlined,
                  color: colors.iconPrimary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
