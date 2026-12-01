import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/features/reminders/domain/entities/notification_prefs.dart';
import 'package:movify/features/reminders/domain/entities/reminder.dart';
import 'package:movify/features/reminders/presentation/core/reminder_timing.dart';
import 'package:movify/features/reminders/presentation/widgets/reminder_poster.dart';
import 'package:movify/features/reminders/presentation/widgets/swipe_to_remove.dart';

/// Upcoming episodes of one series folded into a row (Figma "Series row"). The
/// "+N" pill opens the episode list.
class SeriesGroupTile extends StatefulWidget {
  const SeriesGroupTile({
    super.key,
    required this.episodes,
    required this.prefs,
    required this.now,
    required this.onOpen,
    required this.onRemove,
  });

  final List<Reminder> episodes;
  final NotificationPrefs prefs;
  final DateTime now;
  final ValueChanged<Reminder> onOpen;
  final ValueChanged<Reminder> onRemove;

  @override
  State<SeriesGroupTile> createState() => _SeriesGroupTileState();
}

class _SeriesGroupTileState extends State<SeriesGroupTile> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final text = Theme.of(context).textTheme;
    final next = widget.episodes.first;
    final following = widget.episodes.every((r) => r.auto);
    final nextTime = reminderTimeLabel(context, next, widget.prefs, widget.now);

    return Padding(
      padding: const EdgeInsets.only(bottom: Space.sm),
      child: Material(
        color: colors.surfaceProfileRow,
        borderRadius: BorderRadius.circular(Radii.sm),
        clipBehavior: Clip.antiAlias,
        child: Column(
          children: [
            InkWell(
              onTap: () => setState(() => _expanded = !_expanded),
              child: Padding(
                padding: const EdgeInsets.all(Space.sm),
                child: Row(
                  children: [
                    ReminderPoster(posterPath: next.posterPath),
                    const SizedBox(width: Space.md),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            next.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: text.titleSmall,
                          ),
                          const SizedBox(height: Space.xsm),
                          Text(
                            following ? 'Series · Following' : 'Series',
                            style: text.labelSmall?.copyWith(
                              color: colors.textContrast,
                            ),
                          ),
                          const SizedBox(height: Space.xsm),
                          Text(
                            'Next: S${next.seasonNumber} E${next.episodeNumber}'
                            ' · $nextTime',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: text.labelSmall?.copyWith(
                              color: colors.primary300,
                            ),
                          ),
                        ],
                      ),
                    ),
                    _CountPill(count: widget.episodes.length - 1, open: _expanded),
                  ],
                ),
              ),
            ),
            AnimatedSize(
              duration: Motion.resolve(context, Motion.medium),
              curve: Motion.standard,
              alignment: Alignment.topCenter,
              child: _expanded
                  ? Column(
                      children: [
                        for (final episode in widget.episodes)
                          SwipeToRemove(
                            key: ValueKey(episode.key),
                            id: episode.key,
                            gap: 0,
                            onRemove: () => widget.onRemove(episode),
                            child: _EpisodeRow(
                              episode: episode,
                              prefs: widget.prefs,
                              now: widget.now,
                              onTap: () => widget.onOpen(episode),
                            ),
                          ),
                      ],
                    )
                  : const SizedBox(width: double.infinity),
            ),
          ],
        ),
      ),
    );
  }
}

class _CountPill extends StatelessWidget {
  const _CountPill({required this.count, required this.open});

  final int count;
  final bool open;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      color: context.colors.surfaceContainerTonal,
      borderRadius: BorderRadius.circular(Radii.full),
    ),
    child: Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: Space.sm,
        vertical: Space.xsm,
      ),
      child: Column(
        children: [
          Text('+$count', style: Theme.of(context).textTheme.labelSmall),
          AnimatedRotation(
            turns: open ? 0.5 : 0,
            duration: Motion.resolve(context, Motion.short),
            curve: Motion.standard,
            child: Icon(
              Icons.keyboard_arrow_down,
              size: 16,
              color: context.colors.iconPrimary,
            ),
          ),
        ],
      ),
    ),
  );
}

class _EpisodeRow extends StatelessWidget {
  const _EpisodeRow({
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
    final when = prefs.fireTimeFor(episode.releaseDate);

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
                  '${DateFormat('EEE, MMM d').format(when)}, '
                  '${TimeOfDay.fromDateTime(when).format(context)}',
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
