import 'package:equatable/equatable.dart';
import 'package:movify/core/utils/enums/content_type.dart';

/// A favorite title (series or upcoming movie) with what a reminder needs.
class FavoriteSeries extends Equatable {
  const FavoriteSeries({
    required this.id,
    required this.title,
    required this.posterPath,
    this.backdropPath,
    this.contentType = ContentType.series,
    this.releaseDate,
  });

  final int id;
  final String title;
  final String posterPath;
  final String? backdropPath;
  final ContentType contentType;

  /// Release date for upcoming movies; unused for series (fetched per episode).
  final DateTime? releaseDate;

  @override
  List<Object?> get props => [
    id,
    title,
    posterPath,
    backdropPath,
    contentType,
    releaseDate,
  ];
}
