import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/features/reminders/domain/entities/notification_prefs.dart';
import 'package:movify/features/reminders/domain/entities/reminder.dart';
import 'package:movify/features/reminders/presentation/core/reminder_timing.dart';

/// One episode row inside an expanded [SeriesGroupTile].
class SeriesEpisodeRow extends StatelessWidget {
  const SeriesEpisodeRow({
    super.key,
    required this.episode,
    required this.prefs,
    required this.now,
    required this.onTap,
  });

  final Reminder episode;
  final NotificationPrefs prefs;
  final DateTime now;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final text = Theme.of(context).textTheme;

    return Material(
      color: colors.surfaceProfileRow,
      child: InkWell(
        onTap: onTap,
        child: DecoratedBox(
          decoration: BoxDecoration(
            border: Border(top: BorderSide(color: colors.surfaceDivider)),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: Space.lg,
              vertical: Space.md,
            ),
            child: Row(
              children: [
                DecoratedBox(
                  decoration: BoxDecoration(
                    color: colors.primary300,
                    shape: BoxShape.circle,
                  ),
                  child: const SizedBox.square(dimension: 6),
                ),
                const SizedBox(width: Space.md),
                Text(
                  'S${episode.seasonNumber} E${episode.episodeNumber}',
                  style: text.titleSmall,
                ),
                const Spacer(),
                Text(
                  reminderTimeLabel(context, episode, prefs, now),
                  style: text.labelSmall?.copyWith(color: colors.textContrast),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
