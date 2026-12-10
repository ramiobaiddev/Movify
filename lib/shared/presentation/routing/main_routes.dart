import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/core/routing/route_name.dart';
import 'package:movify/core/routing/route_paths.dart';
import 'package:movify/core/routing/screens/force_update_screen.dart';
import 'package:movify/core/routing/screens/maintenance_screen.dart';
import 'package:movify/core/routing/transition/app_transition.dart';
import 'package:movify/core/utils/enums/content_type.dart';
import 'package:movify/features/discover/presentation/views/discover_screen.dart';
import 'package:movify/features/discover/presentation/views/genres_screen.dart';
import 'package:movify/features/favorite/presentation/views/favorite_view.dart';
import 'package:movify/features/home/presentation/views/home_feed_view.dart';
import 'package:movify/features/profile/presentation/views/about_view.dart';
import 'package:movify/features/profile/presentation/views/profile_view.dart';
import 'package:movify/features/recently_viewed/presentation/views/recently_viewed_screen.dart';
import 'package:movify/features/reminders/presentation/views/coming_up_screen.dart';
import 'package:movify/features/reminders/presentation/views/notifications_screen.dart';
import 'package:movify/features/reminders/presentation/views/notifications_settings_screen.dart';
import 'package:movify/features/see_all/presentation/models/see_all_args.dart';
import 'package:movify/features/see_all/presentation/views/see_all_view.dart';
import 'package:movify/shared/presentation/widgets/navigation/navigation_views.dart';
import 'package:movify/shared/presentation/widgets/navigation/tab_reselect_scope.dart';

class MainRoutes {
  static List<RouteBase> get routes => [
    GoRoute(
      path: RoutePaths.root,
      name: RouteName.root,
      builder: (context, state) => Scaffold(
        backgroundColor: context.colors.surfacePrimary,
        body: const Center(child: CircularProgressIndicator()),
      ),
    ),
    GoRoute(
      path: RoutePaths.maintenance,
      name: RouteName.maintenanceScreen,
      builder: (context, state) => const MaintenanceScreen(),
    ),
    GoRoute(
      path: RoutePaths.forceUpdate,
      name: RouteName.forceUpdateScreen,
      builder: (context, state) => const ForceUpdateScreen(),
    ),
    GoRoute(
      path: RoutePaths.seeAll,
      name: RouteName.seeAll,
      pageBuilder: (context, state) => AppTransitions.cupertino(
        child: SeeAllView(
          args: state.extra as SeeAllArgs? ??
              const SeeAllArgs.discover(kind: ContentType.movies),
        ),
        state: state,
      ),
    ),
    GoRoute(
      path: RoutePaths.recentlyViewed,
      name: RouteName.recentlyViewed,
      pageBuilder: (context, state) => AppTransitions.cupertino(
        child: const RecentlyViewedScreen(),
        state: state,
      ),
    ),
    GoRoute(
      path: RoutePaths.notifications,
      name: RouteName.notifications,
      pageBuilder: (context, state) => AppTransitions.cupertino(
        child: const NotificationsScreen(),
        state: state,
      ),
    ),
    GoRoute(
      path: RoutePaths.comingUp,
      name: RouteName.comingUp,
      pageBuilder: (context, state) => AppTransitions.cupertino(
        child: const ComingUpScreen(),
        state: state,
      ),
    ),
    GoRoute(
      path: RoutePaths.notificationsSettings,
      name: RouteName.notificationsSettings,
      pageBuilder: (context, state) => AppTransitions.cupertino(
        child: const NotificationsSettingsScreen(),
        state: state,
      ),
    ),
    GoRoute(
      path: RoutePaths.genres,
      name: RouteName.genres,
      pageBuilder: (context, state) => AppTransitions.cupertino(
        child: GenresScreen(
          kind: state.extra as ContentType? ?? ContentType.movies,
        ),
        state: state,
      ),
    ),
    GoRoute(
      path: RoutePaths.aboutview,
      name: RouteName.aboutview,
      pageBuilder: (context, state) => AppTransitions.cupertino(
        child: const AboutView(),
        state: state,
      ),
    ),

    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) =>
          NavigationViews(navigationShell: navigationShell),
      branches: [
        // Home Branch
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: RoutePaths.home,
              name: RouteName.home,
              builder: (context, state) => const ScrollToTopOnTabReselect(
                branchIndex: 0,
                child: HomeFeedView(),
              ),
            ),
          ],
        ),
        // Discover Branch
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: RoutePaths.discover,
              name: RouteName.discover,
              builder: (context, state) => const ScrollToTopOnTabReselect(
                branchIndex: 1,
                child: DiscoverScreen(),
              ),
            ),
          ],
        ),
        // Favorite Branch
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: RoutePaths.favorite,
              name: RouteName.favorite,
              builder: (context, state) => const ScrollToTopOnTabReselect(
                branchIndex: 2,
                child: FavoriteView(),
              ),
            ),
          ],
        ),
        // Profile Branch
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: RoutePaths.profile,
              name: RouteName.profile,
              builder: (context, state) => const ScrollToTopOnTabReselect(
                branchIndex: 3,
                child: ProfileView(),
              ),
            ),
          ],
        ),
      ],
    ),
  ];
}
