import 'package:flutter/material.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/features/reminders/domain/entities/notification_prefs.dart';
import 'package:movify/features/reminders/domain/entities/reminder.dart';
import 'package:movify/features/reminders/presentation/core/reminder_timing.dart';
import 'package:movify/features/reminders/presentation/widgets/following_tage.dart';
import 'package:movify/features/reminders/presentation/widgets/reminder_poster.dart';
import 'package:movify/features/reminders/presentation/widgets/series_count_pill.dart';
import 'package:movify/features/reminders/presentation/widgets/series_episode_row.dart';
import 'package:movify/features/reminders/presentation/widgets/swipe_to_remove.dart';
import 'package:movify/l10n/app_localizations.dart';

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
    this.timeOnly = false,
  });

  final List<Reminder> episodes;
  final NotificationPrefs prefs;
  final DateTime now;
  final ValueChanged<Reminder> onOpen;
  final ValueChanged<Reminder> onRemove;

  /// The section header already gives the day.
  final bool timeOnly;

  @override
  State<SeriesGroupTile> createState() => _SeriesGroupTileState();
}

class _SeriesGroupTileState extends State<SeriesGroupTile> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final text = Theme.of(context).textTheme;
    final local = AppLocalizations.of(context)!;
    final next = widget.episodes.first;
    final following = widget.episodes.any((r) => r.auto);
    final nextTime = reminderTimeLabel(
      context,
      next,
      widget.prefs,
      widget.now,
      timeOnly: widget.timeOnly,
    );

    return Padding(
      padding: const EdgeInsets.only(bottom: Space.sm),
      child: Material(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(Radii.sm),
          side: BorderSide(
            color: colors.surfaceDivider.withValues(alpha: 0.45),
          ),
        ),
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
                          Row(
                            children: [
                              Text(
                                local.seriesType,
                                style: text.labelSmall?.copyWith(
                                  color: colors.textContrast,
                                ),
                              ),
                              if (following) ...[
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
                                  '${local.nextEpisodeLabel(next.seasonNumber.toString(), next.episodeNumber.toString())}'
                                  ' · $nextTime',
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
                    SeriesCountPill(
                      count: widget.episodes.length - 1,
                      open: _expanded,
                    ),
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
                            child: SeriesEpisodeRow(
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
