import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/core/network/tmdb/tmdb_image_size.dart';
import 'package:movify/features/details/presentation/core/details_links.dart';
import 'package:movify/features/details/presentation/models/details_content.dart';
import 'package:movify/features/details/presentation/widgets/seasons/sort_toggle.dart';
import 'package:movify/features/see_all/presentation/widgets/top_bar/see_all_top_bar.dart';
import 'package:movify/l10n/app_localizations.dart';
import 'package:movify/shared/presentation/widgets/layout/poster_grid_layout.dart';
import 'package:movify/shared/presentation/widgets/layout/screen_gutter.dart';
import 'package:movify/shared/presentation/widgets/layout/size_config.dart';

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

  @override
  Widget build(BuildContext context) {
    final series = widget.series;
    final seasons = series.seasons;
    final layout = PosterGridLayout.of(context);
    final screenwidth = MediaQuery.widthOf(context);
    final isMobile = screenwidth < SizeConfig.tablet;

    return Scaffold(
      backgroundColor: context.colors.surfacePrimary,
      body: SafeArea(
        bottom: false,
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: ScreenGutter(
                child: SeeAllTopBar(
                  title: AppLocalizations.of(context)!.seasons,
                  showResetButton: false,
                  trailing: SortToggle(
                    newestFirst: _newestFirst,
                    onTap: () => setState(() => _newestFirst = !_newestFirst),
                  ),
                ),
              ),
            ),
            SliverPadding(
              padding: EdgeInsets.fromLTRB(
                Space.lg,
                Space.lg,
                Space.lg,
                MediaQuery.paddingOf(context).bottom + Space.x3xl,
              ),
              sliver: SliverGrid.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: isMobile ? 2 : 4,
                  crossAxisSpacing: Space.md,
                  mainAxisSpacing: Space.lg,
                  childAspectRatio: layout.childAspectRatio,
                ),
                itemCount: seasons.length,
                itemBuilder: (context, index) {
                  final season = _newestFirst
                      ? seasons[seasons.length - 1 - index]
                      : seasons[index];

                  return PosterCard(
                    imageUrl: tmdbImageSize(
                      TmdbImageSize.w500,
                      season.posterPath ?? series.posterPath ?? '',
                    ),
                    title: season.name,
                    subtitle: season.localizedEpisodesLabel(context),
                    rating: season.rating,
                    onTap: () => context.openSeason(series, season),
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
