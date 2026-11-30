// presentation/models/card_display_model.dart
// ✅ Pure Dart — no Flutter imports, no abstract
import 'package:equatable/equatable.dart';
import 'package:movify/core/utils/enums/content_type.dart';

final class CardDisplayModel extends Equatable {
  final int id;
  final String title;
  final String posterPath;
  final String? backdropPath;
  final double? rating;
  final List<int>? genreIds;
  final String? date;
  final num? popularity;
  final ContentType contentType;

  const CardDisplayModel({
    required this.id,
    required this.title,
    required this.posterPath,
    this.backdropPath,
    this.rating,
    this.genreIds,
    this.date,
    this.popularity,
    required this.contentType,
  });

  @override
  List<Object?> get props => [
    id,
    title,
    posterPath,
    backdropPath,
    rating,
    genreIds,
    date,
    popularity,
    contentType,
  ];
}

/// Identity of a title in a paged list (`PagedCubit(keyOf: cardKey)`): the
/// same TMDB id of the same type, whatever else changed between requests.
(ContentType, int) cardKey(CardDisplayModel card) =>
    (card.contentType, card.id);
