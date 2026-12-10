import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/features/details/presentation/core/details_links.dart';
import 'package:movify/features/details/presentation/models/season_content.dart';
import 'package:movify/features/details/presentation/widgets/common/cast_row.dart';
import 'package:movify/features/details/presentation/widgets/episodes/episode_breadcrumb.dart';
import 'package:movify/features/details/presentation/widgets/episodes/episode_facts.dart';
import 'package:movify/features/reminders/domain/entities/reminder.dart';
import 'package:movify/features/reminders/presentation/widgets/reminder_section.dart';
import 'package:movify/l10n/app_localizations.dart';
import 'package:movify/shared/presentation/widgets/common/expandable_text.dart';
import 'package:movify/shared/presentation/widgets/layout/screen_gutter.dart';

/// Title, facts, overview and guest stars of one episode.
class EpisodeContentBody extends StatelessWidget {
  const EpisodeContentBody({
    super.key,
    required this.episode,
    required this.seriesTitle,
    required this.seasonTitle,
    required this.onSeries,
    required this.onSeason,
    this.reminder,
    this.hasBottomBar = false,
  });

  final EpisodeItem episode;
  final String? seriesTitle;
  final String seasonTitle;
  final VoidCallback onSeries;
  final VoidCallback onSeason;

  /// Reminder for this episode when it has an air date; [ReminderSection]
  /// hides itself once the reminder time has passed.
  final Reminder? reminder;
  final bool hasBottomBar;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final text = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ScreenGutter(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              EpisodeBreadcrumb(
                seriesTitle: seriesTitle,
                seasonTitle: seasonTitle,
                onSeries: onSeries,
                onSeason: onSeason,
              ),
              const SizedBox(height: Space.xsm),
              Text(episode.name, style: text.titleLarge),
              const SizedBox(height: Space.xsm),
              EpisodeFacts(episode: episode),
              if (reminder != null) ...[
                const SizedBox(height: Space.lg),
                ReminderSection(reminder: reminder!),
              ],
              if (episode.overview.isNotEmpty) ...[
                const SizedBox(height: Space.x2xl),
                Text(
                  AppLocalizations.of(context)!.overview,
                  style: text.titleMedium?.copyWith(color: colors.textPrimary),
                ),
                const SizedBox(height: Space.md),
                ExpandableText(text: episode.overview),
              ],
            ],
          ),
        ),
        if (episode.guestStars.isNotEmpty) ...[
          const SizedBox(height: Space.x2xl),
          CastRow(
            title: AppLocalizations.of(context)!.guestStars,
            dense: true,
            cast: episode.guestStars,
            onTap: (person) => context.openPerson(person.id),
          ),
        ],
        SizedBox(
          height:
              Space.x3xl +
              (hasBottomBar ? 0 : MediaQuery.paddingOf(context).bottom),
        ),
      ],
    );
  }
}
