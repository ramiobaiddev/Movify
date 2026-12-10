import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/core/routing/route_name.dart';
import 'package:movify/core/utils/enums/content_type.dart';
import 'package:movify/features/home/presentation/extensions/main_vertical_card_extention.dart';
import 'package:movify/features/home/presentation/feeds/feed_fetchers.dart';
import 'package:movify/features/home/presentation/widgets/rows/home_chip_row.dart';
import 'package:movify/features/home/presentation/widgets/rows/home_fixed_row.dart';
import 'package:movify/features/people/presentation/widgets/popular_people_row.dart';
import 'package:movify/features/recently_viewed/presentation/widgets/recently_viewed_row.dart';
import 'package:movify/features/reminders/presentation/widgets/coming_up_row.dart';
import 'package:movify/features/see_all/presentation/models/see_all_args.dart';
import 'package:movify/l10n/app_localizations.dart';
import 'package:movify/shared/domain/entites/discover_filters.dart';
import 'package:movify/shared/domain/enums/discover_sort.dart';
import 'package:movify/shared/presentation/models/card_display_model.dart';

/// Lazily builds one discovery row by [index] for [HomeFeedViewBody].
class HomeFeedRowItem extends StatelessWidget {
  const HomeFeedRowItem({
    super.key,
    required this.index,
    required this.fetchers,
  });

  static const int rowCount = 9;

  final int index;
  final FeedFetchers fetchers;

  void _openDetails(
    BuildContext context,
    CardDisplayModel item,
    String heroTag,
  ) {
    final routeName = item.contentType == ContentType.movies
        ? RouteName.movieDetail
        : RouteName.tvDetail;

    context.pushNamed(
      routeName,
      pathParameters: {'id': item.id.toString()},
      extra: item.toNavigationData(heroTag: heroTag),
    );
  }

  void _openSeeAll(BuildContext context, SeeAllArgs args) {
    context.pushNamed(RouteName.seeAll, extra: args);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return switch (index) {
      0 => const ComingUpRow(),
      1 => const RecentlyViewedRow(),
      2 => Padding(
        padding: const EdgeInsets.only(bottom: Space.xl),
        child: HomeChipRow(
          rowId: 'for_you',
          title: l10n.homeForYou,
          fetchers: fetchers,
          filters: const DiscoverFilters(),
          onItemTap: (item, heroTag) => _openDetails(context, item, heroTag),
          onSeeAll: (kind) => _openSeeAll(
            context,
            SeeAllArgs.discover(kind: kind, title: l10n.homeForYou),
          ),
        ),
      ),
      3 => Padding(
        padding: const EdgeInsets.only(bottom: Space.xl),
        child: HomeFixedRow(
          title: l10n.upcomingMovies,
          kind: ContentType.movies,
          endPoint: FeedEndpoint.movieUpcoming,
          fetchers: fetchers,
          onItemTap: (item, heroTag) => _openDetails(context, item, heroTag),
          onSeeAll: () => _openSeeAll(
            context,
            SeeAllArgs.fixed(
              kind: ContentType.movies,
              endPoint: FeedEndpoint.movieUpcoming,
              title: l10n.upcomingMovies,
            ),
          ),
        ),
      ),
      4 => const Padding(
        padding: EdgeInsets.only(bottom: Space.xl),
        child: PopularPeopleRow(),
      ),
      5 => Padding(
        padding: const EdgeInsets.only(bottom: Space.xl),
        child: HomeFixedRow(
          title: l10n.onTheAir,
          kind: ContentType.series,
          endPoint: FeedEndpoint.seriesOnTheAir,
          fetchers: fetchers,
          onItemTap: (item, heroTag) => _openDetails(context, item, heroTag),
          onSeeAll: () => _openSeeAll(
            context,
            SeeAllArgs.fixed(
              kind: ContentType.series,
              endPoint: FeedEndpoint.seriesOnTheAir,
              title: l10n.onTheAir,
            ),
          ),
        ),
      ),
      6 => Padding(
        padding: const EdgeInsets.only(bottom: Space.xl),
        child: HomeFixedRow(
          title: l10n.airingToday,
          kind: ContentType.series,
          endPoint: FeedEndpoint.seriesAiringToday,
          fetchers: fetchers,
          onItemTap: (item, heroTag) => _openDetails(context, item, heroTag),
          onSeeAll: () => _openSeeAll(
            context,
            SeeAllArgs.fixed(
              kind: ContentType.series,
              endPoint: FeedEndpoint.seriesAiringToday,
              title: l10n.airingToday,
            ),
          ),
        ),
      ),
      7 => Padding(
        padding: const EdgeInsets.only(bottom: Space.xl),
        child: HomeFixedRow(
          title: l10n.inTheatersNow,
          kind: ContentType.movies,
          endPoint: FeedEndpoint.movieNowPlaying,
          fetchers: fetchers,
          onItemTap: (item, heroTag) => _openDetails(context, item, heroTag),
          onSeeAll: () => _openSeeAll(
            context,
            SeeAllArgs.fixed(
              kind: ContentType.movies,
              endPoint: FeedEndpoint.movieNowPlaying,
              title: l10n.inTheatersNow,
            ),
          ),
        ),
      ),
      8 => HomeChipRow(
        rowId: 'all_time_favorites',
        title: l10n.allTimeFavorites,
        fetchers: fetchers,
        filters: const DiscoverFilters(sort: DiscoverSort.rating),
        onItemTap: (item, heroTag) => _openDetails(context, item, heroTag),
        onSeeAll: (kind) => _openSeeAll(
          context,
          SeeAllArgs.discover(
            kind: kind,
            filters: const DiscoverFilters(sort: DiscoverSort.rating),
            title: l10n.allTimeFavorites,
          ),
        ),
      ),
      _ => const SizedBox.shrink(),
    };
  }
}
