import 'package:go_router/go_router.dart';
import 'package:movify/core/routing/route_name.dart';
import 'package:movify/core/utils/enums/content_type.dart';
import 'package:movify/features/favorite/domain/entities/favorite_entity.dart';
import 'package:movify/features/home/presentation/extensions/main_vertical_card_extention.dart';
import 'package:movify/shared/presentation/models/card_display_model.dart';

/// Opens Movie or Series Details for a saved favorite.
void openFavoriteDetails(GoRouter router, FavoriteEntity item) {
  final card = item.toCardDisplay();
  router.pushNamed(
    card.contentType == ContentType.movies
        ? RouteName.movieDetail
        : RouteName.tvDetail,
    pathParameters: {'id': card.id.toString()},
    extra: card.toNavigationData(),
  );
}

extension FavoriteToCardDisplay on FavoriteEntity {
  /// Lets a favorite reuse the shared year label and details navigation.
  CardDisplayModel toCardDisplay() => CardDisplayModel(
    id: specificId,
    title: title,
    posterPath: posterImage,
    backdropPath: backdropImage,
    rating: rating,
    genreIds: genres,
    date: date,
    contentType: contentType,
  );
}

extension CardDisplayToFavorite on CardDisplayModel {
  /// What a poster's heart icon saves.
  FavoriteEntity toFavorite() => FavoriteEntity(
    specificId: id,
    tmbdId: id,
    title: title,
    posterImage: posterPath,
    backdropImage: backdropPath ?? posterPath,
    contentType: contentType,
    date: date ?? '',
    rating: rating ?? 0,
    genres: genreIds ?? const [],
  );
}
