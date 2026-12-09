import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:movify/core/routing/route_name.dart';
import 'package:movify/core/utils/enums/content_type.dart';
import 'package:movify/features/details/presentation/core/details_data_navigation.dart';
import 'package:movify/features/reminders/domain/entities/reminder.dart';

/// Opens the title a reminder is about.
void openReminderTitle(GoRouter router, Reminder reminder) {
  final date = reminder.releaseDate.toIso8601String().substring(0, 10);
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

extension ReminderLinks on BuildContext {
  void openReminder(Reminder reminder) =>
      openReminderTitle(GoRouter.of(this), reminder);

  void openComingUp() => pushNamed(RouteName.comingUp);
}
