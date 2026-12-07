import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/core/di/service_locator.dart';
import 'package:movify/core/routing/route_name.dart';
import 'package:movify/core/utils/enums/content_type.dart';
import 'package:movify/features/home/presentation/extensions/main_vertical_card_extention.dart';
import 'package:movify/features/home/presentation/feeds/feed_fetchers.dart';
import 'package:movify/features/home/presentation/widgets/home_hero_section.dart';
import 'package:movify/features/home/presentation/widgets/rows/home_chip_row.dart';
import 'package:movify/features/home/presentation/widgets/rows/home_fixed_row.dart';
import 'package:movify/features/people/presentation/widgets/popular_people_row.dart';
import 'package:movify/features/recently_viewed/presentation/widgets/recently_viewed_row.dart';
import 'package:movify/features/reminders/presentation/widgets/coming_up_row.dart';
import 'package:movify/features/reminders/presentation/widgets/notifications_home_top_bar.dart';
import 'package:movify/features/see_all/presentation/models/see_all_args.dart';
import 'package:movify/l10n/app_localizations.dart';
import 'package:movify/shared/domain/entites/discover_filters.dart';
import 'package:movify/shared/domain/enums/discover_sort.dart';
import 'package:movify/shared/presentation/models/card_display_model.dart';

class HomeFeedViewBody extends StatelessWidget {
  const HomeFeedViewBody({super.key, this.fetchers});

  final FeedFetchers? fetchers;

  FeedFetchers get _fetchers => fetchers ?? getIt<FeedFetchers>();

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
    final f = _fetchers;
    final l10n = AppLocalizations.of(context)!;

    return CustomScrollView(
      physics: const BouncingScrollPhysics(),
      slivers: [
        // ── 1. Top Bar (Branding & Action) ──
        const SliverToBoxAdapter(child: NotificationsHomeTopBar()),

        const SliverToBoxAdapter(child: SizedBox(height: Space.md)),

        // ── 2. Hero 3D Trending Carousel ──
        SliverToBoxAdapter(child: HomeHeroSection(fetchers: f)),

        const SliverToBoxAdapter(child: SizedBox(height: Space.x2xl)),

        // ── 3. Discovery Feed Rows ──
        SliverList.list(
          children: [
            // "Coming up for you" (hidden until the user sets a reminder)
            const ComingUpRow(),

            // "Recently viewed" (hidden until the user opens a title)
            const RecentlyViewedRow(),

            // "For you" (Chip row: Movies / TV shows)
            HomeChipRow(
              rowId: 'for_you',
              title: l10n.homeForYou,
              fetchers: f,
              filters: const DiscoverFilters(),
              onItemTap: (item, heroTag) =>
                  _openDetails(context, item, heroTag),
              onSeeAll: (kind) => _openSeeAll(
                context,
                SeeAllArgs.discover(kind: kind, title: l10n.homeForYou),
              ),
            ),

            const SizedBox(height: Space.xl),

            // "Upcoming movies" (Fixed row)
            HomeFixedRow(
              title: l10n.upcomingMovies,
              kind: ContentType.movies,
              endPoint: FeedEndpoint.movieUpcoming,
              fetchers: f,
              onItemTap: (item, heroTag) =>
                  _openDetails(context, item, heroTag),
              onSeeAll: () => _openSeeAll(
                context,
                SeeAllArgs.fixed(
                  kind: ContentType.movies,
                  endPoint: FeedEndpoint.movieUpcoming,
                  title: l10n.upcomingMovies,
                ),
              ),
            ),

            const SizedBox(height: Space.xl),

            // "Popular actors"
            const PopularPeopleRow(),

            const SizedBox(height: Space.xl),

            // "On the air" (Fixed TV row)
            HomeFixedRow(
              title: l10n.onTheAir,
              kind: ContentType.series,
              endPoint: FeedEndpoint.seriesOnTheAir,
              fetchers: f,
              onItemTap: (item, heroTag) =>
                  _openDetails(context, item, heroTag),
              onSeeAll: () => _openSeeAll(
                context,
                SeeAllArgs.fixed(
                  kind: ContentType.series,
                  endPoint: FeedEndpoint.seriesOnTheAir,
                  title: l10n.onTheAir,
                ),
              ),
            ),

            const SizedBox(height: Space.xl),

            // "Airing today" (Fixed TV row)
            HomeFixedRow(
              title: l10n.airingToday,
              kind: ContentType.series,
              endPoint: FeedEndpoint.seriesAiringToday,
              fetchers: f,
              onItemTap: (item, heroTag) =>
                  _openDetails(context, item, heroTag),
              onSeeAll: () => _openSeeAll(
                context,
                SeeAllArgs.fixed(
                  kind: ContentType.series,
                  endPoint: FeedEndpoint.seriesAiringToday,
                  title: l10n.airingToday,
                ),
              ),
            ),

            const SizedBox(height: Space.xl),

            // "In theater now" (Fixed Movie row)
            HomeFixedRow(
              title: l10n.inTheatersNow,
              kind: ContentType.movies,
              endPoint: FeedEndpoint.movieNowPlaying,
              fetchers: f,
              onItemTap: (item, heroTag) =>
                  _openDetails(context, item, heroTag),
              onSeeAll: () => _openSeeAll(
                context,
                SeeAllArgs.fixed(
                  kind: ContentType.movies,
                  endPoint: FeedEndpoint.movieNowPlaying,
                  title: l10n.inTheatersNow,
                ),
              ),
            ),

            const SizedBox(height: Space.xl),

            // "All-time favorites" (Chip row sorted by rating)
            HomeChipRow(
              rowId: 'all_time_favorites',
              title: l10n.allTimeFavorites,
              fetchers: f,
              filters: const DiscoverFilters(sort: DiscoverSort.rating),
              onItemTap: (item, heroTag) =>
                  _openDetails(context, item, heroTag),
              onSeeAll: (kind) => _openSeeAll(
                context,
                SeeAllArgs.discover(
                  kind: kind,
                  filters: const DiscoverFilters(sort: DiscoverSort.rating),
                  title: l10n.allTimeFavorites,
                ),
              ),
            ),
          ],
        ),

        const SliverSafeArea(
          top: false,
          sliver: SliverToBoxAdapter(child: SizedBox(height: Space.lg)),
        ),
      ],
    );
  }
}
