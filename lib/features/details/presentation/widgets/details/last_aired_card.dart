import 'package:flutter/material.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/features/details/presentation/models/details_content.dart';
import 'package:movify/features/details/presentation/widgets/details/last_aired_info.dart';
import 'package:movify/features/details/presentation/widgets/seasons/episode_still.dart';

/// The most recent episode; tapping it opens that episode.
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
    final text = Theme.of(context).textTheme;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: colors.surfaceProfileRow,
          borderRadius: BorderRadius.circular(Radii.lg),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: Space.lg,
            vertical: Space.lg,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Last aired',
                style: text.titleSmall?.copyWith(color: colors.textPrimary),
              ),
              const SizedBox(height: Space.lg),
              Row(
                children: [
                  EpisodeStill(
                    path: episode.stillPath,
                    fallbackPath: fallbackStillPath,
                  ),
                  const SizedBox(width: Space.lg),
                  Expanded(child: LastAiredInfo(episode: episode)),
                  Icon(
                    Icons.chevron_right_rounded,
                    size: 24,
                    color: colors.iconPrimary,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
