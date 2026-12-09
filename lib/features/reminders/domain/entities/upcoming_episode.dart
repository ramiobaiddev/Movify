import 'package:equatable/equatable.dart';

/// An episode with an announced air date that has not passed.
class UpcomingEpisode extends Equatable {
  const UpcomingEpisode({
    required this.seasonNumber,
    required this.episodeNumber,
    required this.airDate,
  });

  final int seasonNumber;
  final int episodeNumber;
  final DateTime airDate;

  @override
  List<Object?> get props => [seasonNumber, episodeNumber, airDate];
}
