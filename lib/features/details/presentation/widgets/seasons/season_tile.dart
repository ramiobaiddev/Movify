import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/core/network/api/services/tmdb/tmdb_image_size.dart';
import 'package:movify/core/utils/extensions/nullable_string_extension.dart';
import 'package:movify/features/details/presentation/models/details_content.dart';

/// Rich row for one season in the seasons bottom sheet, matching [EpisodeTile].
class SeasonTile extends StatelessWidget {
  const SeasonTile({
    super.key,
    required this.season,
    required this.onTap,
    this.selected = false,
  });

  static const double _posterWidth = 48;
  static const double _posterHeight = 72;

  final SeasonItem season;
  final VoidCallback onTap;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final text = Theme.of(context).textTheme;
    final poster = season.posterPath.nonEmptyOrNull;
    final year = season.airDate != null && season.airDate!.length >= 4
        ? season.airDate!.substring(0, 4)
        : null;
    final rating = season.rating;
    final meta = [
      ?year,
      if (season.episodesLabel case final label?) label,
      if (rating != null && rating > 0) '★ ${rating.toStringAsFixed(1)}',
    ].join(' · ');

    final placeholder = Center(
      child: Icon(Icons.movie_outlined, size: 20, color: colors.iconSecondary),
    );

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: selected
              ? colors.primaryDefault.withValues(alpha: 0.15)
              : null,
          borderRadius: BorderRadius.circular(Radii.md),
        ),
        child: Padding(
          padding: selected
              ? const EdgeInsets.all(Space.sm)
              : EdgeInsets.zero,
          child: Row(
            children: [
              HairlineFrame(
                borderRadius: Radii.sm,
                child: SizedBox(
                  width: _posterWidth,
                  height: _posterHeight,
                  child: ColoredBox(
                    color: colors.surfacePlaceholderImage,
                    child: poster == null
                        ? placeholder
                        : CachedNetworkImage(
                            imageUrl: tmdbImageSize(TmdbImageSize.w300, poster),
                            fit: BoxFit.cover,
                            memCacheWidth:
                                (_posterWidth *
                                        MediaQuery.devicePixelRatioOf(context))
                                    .round(),
                            fadeInDuration: Motion.short,
                            errorWidget: (_, _, _) => placeholder,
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
                      season.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: text.titleSmall?.copyWith(
                        color: colors.textPrimary,
                      ),
                    ),
                    if (meta.isNotEmpty) ...[
                      const SizedBox(height: Space.xsm),
                      Text(
                        meta,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: text.bodySmall?.copyWith(
                          color: colors.textContrast,
                          fontFeatures: const [FontFeature.tabularFigures()],
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: Space.sm),
              Icon(
                selected
                    ? Icons.check_circle_rounded
                    : Icons.chevron_right_rounded,
                size: 22,
                color: selected ? colors.primaryDefault : colors.iconSecondary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
