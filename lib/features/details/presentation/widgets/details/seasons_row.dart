import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/core/network/tmdb/tmdb_image_size.dart';
import 'package:movify/features/details/presentation/models/details_content.dart';
import 'package:movify/features/details/presentation/widgets/seasons/sort_toggle.dart';
import 'package:movify/features/home/presentation/widgets/rows/poster_row_metrics.dart';
import 'package:movify/l10n/app_localizations.dart';
import 'package:movify/shared/presentation/widgets/common/section_title.dart';

/// One poster per season, with the season count on the left and a sort toggle
/// on the right.
class SeasonsRow extends StatefulWidget {
  const SeasonsRow({
    super.key,
    required this.seasons,
    required this.fallbackPosterPath,
    required this.onTap,
    this.onTitleTap,
  });

  static const double posterWidth = 95;

  final List<SeasonItem> seasons;

  /// Series poster, for seasons that have none of their own.
  final String? fallbackPosterPath;
  final ValueChanged<SeasonItem> onTap;
  final VoidCallback? onTitleTap;

  @override
  State<SeasonsRow> createState() => _SeasonsRowState();
}

class _SeasonsRowState extends State<SeasonsRow> {
  bool _newestFirst = true;

  @override
  Widget build(BuildContext context) {
    if (widget.seasons.isEmpty) {
      return const SizedBox.shrink();
    }
    final sorted = [...widget.seasons]
      ..sort(
        (a, b) => _newestFirst
            ? b.number.compareTo(a.number)
            : a.number.compareTo(b.number),
      );
    final local = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: Space.lg),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Flexible(
                child: SectionTitle(
                  '${local.seasons} (${sorted.length})',
                  onTap: widget.onTitleTap,
                ),
              ),
              const SizedBox(width: Space.md),
              SortToggle(
                newestFirst: _newestFirst,
                onTap: () => setState(() => _newestFirst = !_newestFirst),
              ),
            ],
          ),
        ),
        const SizedBox(height: Space.lg),
        SizedBox(
          height: PosterRowMetrics.height(
            context,
            width: SeasonsRow.posterWidth,
          ),
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: Space.lg),
            itemCount: sorted.length,
            separatorBuilder: (_, _) => const SizedBox(width: Space.md),
            itemBuilder: (context, index) {
              final season = sorted[index];

              return PosterCard(
                width: SeasonsRow.posterWidth,
                imageUrl: tmdbImageSize(
                  TmdbImageSize.w500,
                  season.posterPath ?? widget.fallbackPosterPath ?? '',
                ),
                title: season.name,
                subtitle: season.localizedEpisodesLabel(context),
                rating: season.rating,
                onTap: () => widget.onTap(season),
              );
            },
          ),
        ),
      ],
    );
  }
}
