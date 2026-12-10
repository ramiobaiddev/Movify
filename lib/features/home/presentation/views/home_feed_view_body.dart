import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/core/di/service_locator.dart';
import 'package:movify/features/home/presentation/feeds/feed_fetchers.dart';
import 'package:movify/features/home/presentation/widgets/home_hero_section.dart';
import 'package:movify/features/home/presentation/widgets/rows/home_feed_row_item.dart';
import 'package:movify/features/reminders/presentation/widgets/notifications_home_top_bar.dart';

class HomeFeedViewBody extends StatefulWidget {
  const HomeFeedViewBody({super.key, this.fetchers});

  final FeedFetchers? fetchers;

  @override
  State<HomeFeedViewBody> createState() => _HomeFeedViewBodyState();
}

class _HomeFeedViewBodyState extends State<HomeFeedViewBody> {
  int _refreshRevision = 0;

  FeedFetchers get _fetchers => widget.fetchers ?? getIt<FeedFetchers>();

  Future<void> _onRefresh() async {
    setState(() => _refreshRevision++);
    await Future<void>.delayed(Motion.medium);
  }

  @override
  Widget build(BuildContext context) {
    final f = _fetchers;

    return RefreshIndicator(
      onRefresh: _onRefresh,
      child: CustomScrollView(
        key: ValueKey(_refreshRevision),
        physics: const AlwaysScrollableScrollPhysics(
          parent: BouncingScrollPhysics(),
        ),
        slivers: [
          // ── 1. Top Bar (Branding & Action) ──
          const SliverToBoxAdapter(child: NotificationsHomeTopBar()),

          const SliverToBoxAdapter(child: SizedBox(height: Space.md)),

          // ── 2. Hero 3D Trending Carousel ──
          SliverToBoxAdapter(child: HomeHeroSection(fetchers: f)),

          const SliverToBoxAdapter(child: SizedBox(height: Space.x2xl)),

          // ── 3. Discovery Feed Rows (lazy) ──
          SliverList.builder(
            itemCount: HomeFeedRowItem.rowCount,
            itemBuilder: (context, index) =>
                HomeFeedRowItem(index: index, fetchers: f),
          ),

          const SliverSafeArea(
            top: false,
            sliver: SliverToBoxAdapter(child: SizedBox(height: Space.lg)),
          ),
        ],
      ),
    );
  }
}
