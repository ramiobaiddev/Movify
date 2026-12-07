import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/features/details/presentation/models/details_content.dart';
import 'package:movify/features/details/presentation/widgets/details/episode_banner_card.dart';
import 'package:movify/features/details/presentation/widgets/details/episode_time_card_info.dart';
import 'package:movify/l10n/app_localizations.dart';

/// Wide banner card for the most recent episode; tapping opens that episode.
class LastAiredCard extends StatelessWidget {
  const LastAiredCard({
    super.key,
    required this.episode,
    required this.onTap,
    this.fallbackStillPath,
  });

  final EpisodeSummary episode;
  final VoidCallback onTap;
  final String? fallbackStillPath;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final l10n = AppLocalizations.of(context)!;

    return Semantics(
      button: true,
      label: l10n.lastAiredEpisode(episode.code, episode.name),
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: EpisodeBannerCard(
          label: l10n.lastAired,
          surfaceColor: colors.surfaceProfileRow,
          imagePath: episode.stillPath,
          fallbackPath: fallbackStillPath,
          child: Row(
            children: [
              Expanded(child: EpisodeTimeCardInfo(episode: episode)),
              const SizedBox(width: Space.sm),
              Icon(
                Icons.chevron_right_rounded,
                size: 24,
                color: colors.iconPrimary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
