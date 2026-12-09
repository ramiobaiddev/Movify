import 'package:movify/features/details/presentation/models/details_content.dart';
import 'package:movify/features/reminders/domain/entities/reminder.dart';

DateTime _dayOf(DateTime date) => DateTime(date.year, date.month, date.day);

extension DetailsContentToReminder on DetailsContent {
  /// Reminder for the title's own release, null when it has no date.
  Reminder? toReminder() {
    final date = releaseDate;
    if (date == null) {
      return null;
    }

    return Reminder(
      id: id,
      contentType: kind,
      title: title,
      posterPath: posterPath ?? '',
      backdropPath: backdropPath,
      releaseDate: _dayOf(date),
    );
  }

  /// Reminder for one episode of this series, null when it has no air date.
  Reminder? toEpisodeReminder(EpisodeSummary episode) {
    final date = episode.airDate;
    if (date == null) {
      return null;
    }

    return Reminder(
      id: id,
      contentType: kind,
      title: title,
      posterPath: posterPath ?? '',
      backdropPath: backdropPath,
      releaseDate: _dayOf(date),
      seasonNumber: episode.seasonNumber,
      episodeNumber: episode.episodeNumber,
    );
  }
}
