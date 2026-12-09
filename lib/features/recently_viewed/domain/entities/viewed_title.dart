import 'package:equatable/equatable.dart';
import 'package:movify/core/utils/enums/content_type.dart';

/// A movie or series the user opened. Holds just what a poster card needs, so
/// Home can show it without a network call.
class ViewedTitle extends Equatable {
  const ViewedTitle({
    required this.id,
    required this.contentType,
    required this.title,
    required this.posterPath,
    this.backdropPath,
    this.rating,
    this.date,
  });

  final int id;

  /// [ContentType.movies] or [ContentType.series].
  final ContentType contentType;
  final String title;
  final String posterPath;
  final String? backdropPath;
  final double? rating;
  final String? date;

  /// A movie and a series can share a TMDB id, so the pair is the identity.
  String get key => '${contentType.name}-$id';

  @override
  List<Object?> get props => [
    id,
    contentType,
    title,
    posterPath,
    backdropPath,
    rating,
    date,
  ];
}
