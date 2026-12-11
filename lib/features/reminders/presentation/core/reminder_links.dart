import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/core/routing/route_name.dart';
import 'package:movify/core/utils/enums/content_type.dart';
import 'package:movify/features/details/presentation/core/details_data_navigation.dart';
import 'package:movify/features/reminders/data/reminder_payload.dart';
import 'package:movify/features/reminders/domain/entities/reminder.dart';

/// Opens the title or episode a reminder is about.
void openReminderTitle(GoRouter router, Reminder reminder) {
  final date = reminder.releaseDate.toIso8601String().substring(0, 10);
  if (reminder.isEpisode) {
    router.pushNamed(
      RouteName.episode,
      queryParameters: {
        'id': '${reminder.id}',
        'season': '${reminder.seasonNumber!}',
        'episode': '${reminder.episodeNumber!}',
      },
      extra: EpisodeNavData(
        tmdbId: reminder.id,
        seasonNumber: reminder.seasonNumber!,
        episodeNumber: reminder.episodeNumber!,
        date: date,
        posterImage: reminder.backdropPath ?? reminder.posterPath,
        backdropImage: reminder.backdropPath,
        seriesPosterPath: reminder.posterPath,
        seriesTitle: reminder.title,
        specificId: reminder.id,
      ),
    );

    return;
  }

  final isMovie = reminder.contentType == ContentType.movies;

  router.pushNamed(
    isMovie ? RouteName.movieDetail : RouteName.tvDetail,
    pathParameters: {'id': reminder.id.toString()},
    extra: isMovie
        ? MovieNavData(
            tmdbId: reminder.id,
            title: reminder.title,
            date: date,
            posterImage: reminder.posterPath,
            backdropImage: reminder.backdropPath,
            specificId: reminder.id,
          )
        : SeriesNavData(
            tmdbId: reminder.id,
            title: reminder.title,
            date: date,
            posterImage: reminder.posterPath,
            backdropImage: reminder.backdropPath,
            specificId: reminder.id,
          ),
  );
}

/// Opens what a notification points at when the reminder itself is gone, so
/// only the ids from its payload are known. The routes need navigation data,
/// so it carries empty title and poster; the screens load the rest from TMDB.
void openTitleFromPayload(GoRouter router, OpenTitle target) {
  if (target.isEpisode) {
    router.pushNamed(
      RouteName.episode,
      queryParameters: {
        'id': '${target.id}',
        'season': '${target.seasonNumber!}',
        'episode': '${target.episodeNumber!}',
      },
      extra: EpisodeNavData(
        tmdbId: target.id,
        seasonNumber: target.seasonNumber!,
        episodeNumber: target.episodeNumber!,
        posterImage: '',
        specificId: target.id,
      ),
    );

    return;
  }

  final isMovie = target.contentType == ContentType.movies;

  router.pushNamed(
    isMovie ? RouteName.movieDetail : RouteName.tvDetail,
    pathParameters: {'id': target.id.toString()},
    extra: isMovie
        ? MovieNavData(
            tmdbId: target.id,
            title: '',
            posterImage: '',
            specificId: target.id,
          )
        : SeriesNavData(
            tmdbId: target.id,
            title: '',
            posterImage: '',
            specificId: target.id,
          ),
  );
}

extension ReminderLinks on BuildContext {
  void openReminder(Reminder reminder) =>
      openReminderTitle(GoRouter.of(this), reminder);

  void openComingUp() => pushNamed(RouteName.comingUp);
}
