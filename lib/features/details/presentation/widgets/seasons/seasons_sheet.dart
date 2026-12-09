import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/core/network/tmdb/tmdb_image_size.dart';
import 'package:movify/features/details/presentation/models/details_content.dart';
import 'package:movify/features/details/presentation/widgets/seasons/sort_toggle.dart';
import 'package:movify/features/home/presentation/widgets/rows/poster_row_metrics.dart';
import 'package:movify/l10n/app_localizations.dart';
import 'package:movify/shared/presentation/widgets/bottom_sheet/app_bottom_sheet.dart';

/// Picker with every season. Returns the chosen season, or null when nothing
/// changed.
Future<SeasonItem?> showSeasonsSheet(
  BuildContext context, {
  required List<SeasonItem> seasons,
  required int currentNumber,
}) async {
  final picked = await AppBottomSheet.show<int>(
    context,
    title: AppLocalizations.of(context)!.seasons,
    child: _SeasonsCarousel(seasons: seasons, currentNumber: currentNumber),
  );
  if (picked == null || picked == currentNumber) {
    return null;
  }
  return seasons.firstWhere((s) => s.number == picked);
}

class _SeasonsCarousel extends StatefulWidget {
  const _SeasonsCarousel({required this.seasons, required this.currentNumber});

  final List<SeasonItem> seasons;
  final int currentNumber;

  @override
  State<_SeasonsCarousel> createState() => _SeasonsCarouselState();
}

class _SeasonsCarouselState extends State<_SeasonsCarousel> {
  static const double _posterWidth = 105;
  bool _newestFirst = true;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final text = Theme.of(context).textTheme;
    final local = AppLocalizations.of(context)!;
    final sorted = [...widget.seasons]
      ..sort(
        (a, b) => _newestFirst
            ? b.number.compareTo(a.number)
            : a.number.compareTo(b.number),
      );

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              local.watchingSeason(widget.currentNumber),
              style: text.bodyMedium?.copyWith(color: colors.textContrast),
            ),
            SortToggle(
              newestFirst: _newestFirst,
              onTap: () => setState(() => _newestFirst = !_newestFirst),
            ),
          ],
        ),
        const SizedBox(height: Space.md),
        SizedBox(
          height: PosterRowMetrics.height(context, width: _posterWidth),
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            itemCount: sorted.length,
            separatorBuilder: (_, _) => const SizedBox(width: Space.md),
            itemBuilder: (context, index) {
              final season = sorted[index];
              final isSelected = season.number == widget.currentNumber;

              return _SeasonCarouselCard(
                season: season,
                width: _posterWidth,
                selected: isSelected,
                onTap: () => Navigator.of(
                  context,
                  rootNavigator: true,
                ).pop(season.number),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _SeasonCarouselCard extends StatelessWidget {
  const _SeasonCarouselCard({
    required this.season,
    required this.width,
    required this.selected,
    required this.onTap,
  });

  final SeasonItem season;
  final double width;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final poster = season.posterPath;

    return Opacity(
      opacity: selected ? 1.0 : 0.72,
      child: PosterCard(
        width: width,
        imageUrl: poster == null
            ? ''
            : tmdbImageSize(TmdbImageSize.w500, poster),
        title: season.name,
        subtitle: season.localizedEpisodesLabel(context),
        rating: season.rating,
        actionButton: selected ? const _SelectedSeasonBadge() : null,
        onTap: onTap,
      ),
    );
  }
}

class _SelectedSeasonBadge extends StatelessWidget {
  const _SelectedSeasonBadge();

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.primaryDefault,
        shape: BoxShape.circle,
      ),
      child: SizedBox(
        width: 22,
        height: 22,
        child: Icon(Icons.check_rounded, size: 14, color: colors.textOnImage),
      ),
    );
  }
}
