import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/core/di/service_locator.dart';
import 'package:movify/core/routing/route_name.dart';
import 'package:movify/core/routing/route_paths.dart';
import 'package:movify/core/routing/transition/app_transition.dart';
import 'package:movify/core/utils/enums/content_type.dart';
import 'package:movify/features/details/presentation/core/details_data_navigation.dart';
import 'package:movify/features/details/presentation/cubits/details_cubit/details_cubit.dart';
import 'package:movify/features/details/presentation/models/details_content.dart';
import 'package:movify/features/details/presentation/models/related_args.dart';
import 'package:movify/features/details/presentation/views/all_seasons_view.dart';
import 'package:movify/features/details/presentation/views/cast_crew_view.dart';
import 'package:movify/features/details/presentation/views/details_screen.dart';
import 'package:movify/features/details/presentation/views/episode_screen.dart';
import 'package:movify/features/details/presentation/views/related_view.dart';
import 'package:movify/features/details/presentation/views/reviews_view.dart';
import 'package:movify/features/details/presentation/views/season_view.dart';

class DetailsRoutes {
  static List<GoRoute> get routes => [
    GoRoute(
      path: RoutePaths.season,
      name: RouteName.season,
      pageBuilder: (context, state) => AppTransitions.cupertino(
        child: SeasonView(data: state.extra! as SeasonNavData),
        state: state,
      ),
    ),
    GoRoute(
      path: RoutePaths.reviews,
      name: RouteName.reviews,
      pageBuilder: (context, state) => AppTransitions.cupertino(
        child: ReviewsView(reviews: state.extra! as List<ReviewItem>),
        state: state,
      ),
    ),
    GoRoute(
      path: RoutePaths.castCrew,
      name: RouteName.castCrew,
      pageBuilder: (context, state) => AppTransitions.cupertino(
        child: CastCrewView(cast: state.extra! as List<CastMember>),
        state: state,
      ),
    ),
    GoRoute(
      path: RoutePaths.allSeasons,
      name: RouteName.allSeasons,
      pageBuilder: (context, state) => AppTransitions.cupertino(
        child: AllSeasonsView(series: state.extra! as DetailsContent),
        state: state,
      ),
    ),
    GoRoute(
      path: RoutePaths.related,
      name: RouteName.related,
      pageBuilder: (context, state) => AppTransitions.cupertino(
        child: RelatedView(args: state.extra! as RelatedArgs),
        state: state,
      ),
    ),
    GoRoute(
      path: RoutePaths.episode,
      name: RouteName.episode,
      pageBuilder: (context, state) {
        final data =
            (state.extra as EpisodeNavData?) ??
            _episodeFromQuery(state.uri.queryParameters);
        return AppTransitions.cupertino(
          child: EpisodeScreen(data: data),
          state: state,
        );
      },
    ),
    GoRoute(
      path: RoutePaths.movieDetail,
      name: RouteName.movieDetail,
      pageBuilder: (context, state) {
        final id = int.parse(state.pathParameters['id']!);
        final data =
            (state.extra as MovieNavData?) ??
            MovieNavData(
              tmdbId: id,
              title: '',
              posterImage: '',
              specificId: id,
            );

        return AppTransitions.cupertino(
          state: state,
          child: BlocProvider(
            key: ValueKey('movie-$id'), // guarantees disposal
            create: (_) => getIt<DetailsCubit>()..load(ContentType.movies, id),
            child: DetailsScreen(data: data),
          ),
        );
      },
    ),

    GoRoute(
      path: RoutePaths.tvDetail,
      name: RouteName.tvDetail,
      pageBuilder: (context, state) {
        final id = int.parse(state.pathParameters['id']!);
        final data =
            (state.extra as SeriesNavData?) ??
            SeriesNavData(
              tmdbId: id,
              title: '',
              posterImage: '',
              specificId: id,
            );

        return AppTransitions.cupertino(
          state: state,
          child: BlocProvider(
            key: ValueKey('tv-$id'),
            create: (_) => getIt<DetailsCubit>()..load(ContentType.series, id),
            child: DetailsScreen(data: data),
          ),
        );
      },
    ),
  ];

  static EpisodeNavData _episodeFromQuery(Map<String, String> query) {
    final id = int.tryParse(query['id'] ?? '') ?? 0;
    final season = int.tryParse(query['season'] ?? '') ?? 1;
    final episode = int.tryParse(query['episode'] ?? '') ?? 1;
    return EpisodeNavData(
      tmdbId: id,
      seasonNumber: season,
      episodeNumber: episode,
      posterImage: '',
      specificId: id,
    );
  }
}
