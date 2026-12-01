import 'package:movify/core/utils/enums/content_type.dart';
import 'package:movify/features/details/presentation/core/details_data_navigation.dart';
import 'package:movify/features/recently_viewed/domain/entities/viewed_title.dart';
import 'package:movify/shared/presentation/models/card_display_model.dart';

extension ViewedTitleToCard on ViewedTitle {
  CardDisplayModel toCard() => CardDisplayModel(
    id: id,
    title: title,
    posterPath: posterPath,
    backdropPath: backdropPath,
    rating: rating,
    date: date,
    contentType: contentType,
  );
}

extension NavDataToViewedTitle on DetailsNavigationData {
  /// Null for seasons and episodes: only titles are recorded.
  ViewedTitle? toViewedTitle() => switch (this) {
    MovieNavData(:final title, :final date, :final rating) => ViewedTitle(
      id: tmdbId,
      contentType: ContentType.movies,
      title: title,
      posterPath: posterImage,
      backdropPath: backdropImage,
      rating: rating,
      date: date,
    ),
    SeriesNavData(:final title, :final date, :final rating) => ViewedTitle(
      id: tmdbId,
      contentType: ContentType.series,
      title: title,
      posterPath: posterImage,
      backdropPath: backdropImage,
      rating: rating,
      date: date,
    ),
    _ => null,
  };
}
