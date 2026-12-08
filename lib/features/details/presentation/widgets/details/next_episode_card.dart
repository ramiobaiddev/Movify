import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/features/details/presentation/mappers/release_countdown.dart';
import 'package:movify/features/details/presentation/models/details_content.dart';
import 'package:movify/features/details/presentation/widgets/details/episode_banner_card.dart';
import 'package:movify/features/details/presentation/widgets/details/episode_time_card_info.dart';
import 'package:movify/features/reminders/domain/entities/reminder.dart';
import 'package:movify/features/reminders/presentation/widgets/reminder_section.dart';
import 'package:movify/l10n/app_localizations.dart';

/// The episode that airs next, with a countdown when the date is known and a
/// reminder button below.
class NextEpisodeCard extends StatelessWidget {
  const NextEpisodeCard({
    super.key,
    required this.episode,
    required this.today,
    this.fallbackStillPath,
    this.reminder,
    required this.onTap,
  });

  final EpisodeSummary episode;
  final DateTime today;
  final String? fallbackStillPath;

  /// Reminder for this episode; null when it has no air date.
  final Reminder? reminder;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final text = Theme.of(context).textTheme;
    final airDate = episode.airDate;

    return GestureDetector(
      onTap: onTap,
      child: EpisodeBannerCard(
        label: AppLocalizations.of(context)!.nextEpisode,
        surfaceColor: colors.surfaceBottomSheet,
        imagePath: episode.stillPath,
        fallbackPath: fallbackStillPath,
        trailing: airDate == null
            ? null
            : Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.schedule_rounded,
                    size: 14,
                    color: colors.primaryDefault,
                  ),
                  const SizedBox(width: Space.xsm),
                  Text(
                    daysUntil(context, airDate, today),
                    style: text.labelSmall?.copyWith(color: colors.textOnImage),
                  ),
                ],
              ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            EpisodeTimeCardInfo(
              episode: episode,
              dateLabel: airDate == null
                  ? null
                  : DateFormat(
                      'EEE, d MMM',
                      Localizations.localeOf(context).languageCode,
                    ).format(airDate),
            ),
            if (reminder != null) ...[
              const SizedBox(height: Space.lg),
              ReminderSection(reminder: reminder!),
            ],
          ],
        ),
      ),
    );
  }
}
