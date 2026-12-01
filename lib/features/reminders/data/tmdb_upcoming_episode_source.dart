import 'package:movify/features/details/domain/entites/series_details_entity.dart';
import 'package:movify/features/details/domain/entites/series_season_details_entitiy.dart';
import 'package:movify/features/details/domain/use_cases/details_params.dart';
import 'package:movify/features/details/domain/use_cases/tv/fetch_series_season_details.dart';
import 'package:movify/features/details/domain/use_cases/tv/fetch_tv_show_details_use_case.dart';
import 'package:movify/features/reminders/domain/entities/upcoming_episode.dart';
import 'package:movify/features/reminders/domain/upcoming_episode_source.dart';

/// Asks TMDB. A series lists its next episode; that episode's season lists
/// the dates of every other announced one.
class TmdbUpcomingEpisodeSource implements UpcomingEpisodeSource {
  TmdbUpcomingEpisodeSource(this._series, this._season);

  final FetchTvShowDetailsUseCase _series;
  final FetchSeriesSeasonDetailsUseCase _season;

  static const _finished = {'ended', 'canceled'};

  @override
  Future<List<UpcomingEpisode>?> upcoming(int seriesId, DateTime today) async {
    final details = await _series(DetailsParams(id: seriesId, type: 'tv'));
    final series = details.fold<SeriesDetailsEntity?>((_) => null, (s) => s);
    if (series == null) {
      return null;
    }
    if (_finished.contains(series.seriesStatus?.toLowerCase())) {
      return const [];
    }

    final seasonNumber = series.nextEpisodeAir?.seasonNumber;
    if (seasonNumber == null) {
      return const [];
    }

    final season = await _season(seriesId, seasonNumber);
    final entity = season.fold<SeriesSeasonDetailsEntity?>(
      (_) => null,
      (s) => s,
    );
    if (entity == null) {
      return null;
    }

    final from = DateTime(today.year, today.month, today.day);
    final episodes = <UpcomingEpisode>[];
    for (final episode in entity.seasonEpisodes) {
      final date = DateTime.tryParse(episode.airDate ?? '');
      final number = episode.episodeNumber;
      if (date != null && number != null && !date.isBefore(from)) {
        episodes.add(
          UpcomingEpisode(
            seasonNumber: seasonNumber,
            episodeNumber: number,
            airDate: DateTime(date.year, date.month, date.day),
          ),
        );
      }
    }

    return episodes;
  }
}
