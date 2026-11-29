import 'package:go_router/go_router.dart';
import 'package:movify/core/di/service_locator.dart';
import 'package:movify/core/routing/route_name.dart';
import 'package:movify/core/utils/enums/content_type.dart';
import 'package:movify/features/details/presentation/core/details_data_navigation.dart';
import 'package:movify/features/reminders/data/reminder_payload.dart';
import 'package:movify/features/reminders/domain/entities/reminder.dart';
import 'package:movify/features/reminders/domain/repo/reminder_repo.dart';

/// Opens what a tapped reminder notification points at.
Future<void> handleReminderTap(String? payload) async {
  final target = ReminderPayload.parse(payload);

  if (target is OpenTitle) {
    final reminders = await getIt<ReminderRepo>().getAll();
    final match = reminders.where(
      (r) => r.id == target.id && r.contentType == target.contentType,
    );
    if (match.isEmpty) {
      return;
    }
    final reminder = match.first;

    getIt<GoRouter>().pushNamed(
      reminder.contentType == ContentType.movies
          ? RouteName.movieDetail
          : RouteName.tvDetail,
      pathParameters: {'id': reminder.id.toString()},
      extra: reminder.toNavigationData(),
    );
  }
}

extension on Reminder {
  DetailsNavigationData toNavigationData() {
    final date = releaseDate.toIso8601String().substring(0, 10);

    return contentType == ContentType.movies
        ? MovieNavData(
            tmdbId: id,
            title: title,
            date: date,
            posterImage: posterPath,
            specificId: id,
          )
        : SeriesNavData(
            tmdbId: id,
            title: title,
            date: date,
            posterImage: posterPath,
            specificId: id,
          );
  }
}
