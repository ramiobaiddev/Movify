import 'package:equatable/equatable.dart';
import 'package:movify/core/utils/enums/content_type.dart';
import 'package:movify/features/reminders/domain/entities/notification_prefs.dart';

/// A release the user asked to be reminded about: a movie, a series premiere,
/// or one episode of a series.
class Reminder extends Equatable {
  const Reminder({
    required this.id,
    required this.contentType,
    required this.title,
    required this.posterPath,
    required this.releaseDate,
    this.backdropPath,
    this.seasonNumber,
    this.episodeNumber,
    this.auto = false,
  });

  /// TMDB id of the movie or series.
  final int id;

  /// [ContentType.movies] or [ContentType.series].
  final ContentType contentType;
  final String title;
  final String posterPath;

  /// Wide image for the Home card; the poster is used when it is missing.
  final String? backdropPath;

  /// Local date of the release. The time of day comes from the preferences.
  final DateTime releaseDate;

  /// Set together for an episode reminder.
  final int? seasonNumber;
  final int? episodeNumber;

  /// Created by following a favorite series, not by tapping Remind me. Not
  /// part of equality: only the release itself is.
  final bool auto;

  /// True once the release day has passed. The release only has a date, so
  /// the day itself still counts as coming up.
  bool isOut(DateTime now) =>
      releaseDate.isBefore(DateTime(now.year, now.month, now.day));

  /// When it lands in Releases: the moment its reminder fires, but never
  /// before the release day itself (a day-before reminder fires early).
  DateTime arrivedAt(NotificationPrefs prefs) {
    final fireAt = prefs.fireTimeFor(releaseDate);

    return fireAt.isAfter(releaseDate) ? fireAt : releaseDate;
  }

  /// True once the reminder has fired on the release day, or the day is past.
  /// Unlike [isOut], the release day counts as soon as its reminder fires.
  bool hasArrived(DateTime now, NotificationPrefs prefs) =>
      !arrivedAt(prefs).isAfter(now);

  bool get isEpisode => seasonNumber != null && episodeNumber != null;

  /// One reminder per release: a movie, a series, or one episode of it.
  String get key => isEpisode
      ? '${contentType.name}-$id-s$seasonNumber-e$episodeNumber'
      : '${contentType.name}-$id';

  /// "Title" or "Title S2 E5".
  String get label => isEpisode ? '$title S$seasonNumber E$episodeNumber' : title;

  @override
  List<Object?> get props => [
    id,
    contentType,
    title,
    posterPath,
    backdropPath,
    releaseDate,
    seasonNumber,
    episodeNumber,
  ];
}
