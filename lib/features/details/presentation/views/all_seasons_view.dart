import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/core/network/tmdb/tmdb_image_size.dart';
import 'package:movify/features/details/presentation/core/details_links.dart';
import 'package:movify/features/details/presentation/models/details_content.dart';
import 'package:movify/features/details/presentation/widgets/seasons/sort_toggle.dart';
import 'package:movify/features/see_all/presentation/widgets/top_bar/see_all_top_bar.dart';
import 'package:movify/l10n/app_localizations.dart';
import 'package:movify/shared/presentation/widgets/layout/poster_grid_layout.dart';

/// Every season of a series as a two-column poster grid. Uses the seasons the
/// details screen already loaded, so nothing is fetched here.
class AllSeasonsView extends StatefulWidget {
  const AllSeasonsView({super.key, required this.series});

  final DetailsContent series;

  @override
  State<AllSeasonsView> createState() => _AllSeasonsViewState();
}

class _AllSeasonsViewState extends State<AllSeasonsView> {
  bool _newestFirst = true;
  bool _entered = false;

  @override
  Widget build(BuildContext context) {
    final series = widget.series;
    final seasons = series.seasons;
    final layout = PosterGridLayout.of(context, mobileColumns: 2);
    if (!_entered) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _entered = true);
    }

    return Scaffold(
      backgroundColor: context.colors.surfacePrimary,
      body: SafeArea(
        bottom: false,
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: SeeAllTopBar(
                title: AppLocalizations.of(context)!.seasons,
                showResetButton: false,
                trailing: SortToggle(
                  newestFirst: _newestFirst,
                  onTap: () => setState(() => _newestFirst = !_newestFirst),
                ),
              ),
            ),
            SliverPadding(
              padding: EdgeInsets.fromLTRB(
                Space.lg,
                Space.md,
                Space.lg,
                MediaQuery.paddingOf(context).bottom + Space.x3xl,
              ),
              sliver: SliverGrid.builder(
                gridDelegate: layout.delegate,
                itemCount: seasons.length,
                itemBuilder: (context, index) {
                  final season = _newestFirst
                      ? seasons[seasons.length - 1 - index]
                      : seasons[index];

                  return Entrance(
                    key: ValueKey(season.id),
                    index: index,
                    initialDelay: Motion.long,
                    animate: !_entered,
                    child: PosterCard(
                      imageUrl: tmdbImageSize(
                        TmdbImageSize.w500,
                        season.posterPath ?? series.posterPath ?? '',
                      ),
                      title: season.name,
                      subtitle: season.localizedSubtitle(context),
                      rating: season.rating,
                      onTap: () => context.openSeason(series, season),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
