import 'package:movify/features/reminders/domain/entities/upcoming_episode.dart';

abstract interface class UpcomingEpisodeSource {
  /// Every episode of [seriesId] with an announced air date from [today] on.
  /// Empty when none is announced. Null when the lookup failed, so the caller
  /// keeps what it has instead of treating the series as finished.
  Future<List<UpcomingEpisode>?> upcoming(int seriesId, DateTime today);
}
