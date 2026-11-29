import 'package:flutter/material.dart';
import 'package:movify/core/utils/enums/content_type.dart';
import 'package:movify/features/discover/core/enum/movie_genre.dart';
import 'package:movify/features/discover/core/enum/tv_genre.dart';
import 'package:movify/features/see_all/presentation/widgets/sheets/studio_bottom_sheet.dart';
import 'package:movify/shared/domain/entites/discover_filters.dart';

/// Pure label formatters for [SeeAllFilterBar] chips.
String firstPlusMore(String first, int count) =>
    count == 1 ? first : '$first +${count - 1}';

String genreFilterLabel(
  BuildContext context,
  ContentType kind,
  Set<int> genreIds,
) {
  if (genreIds.isEmpty) {
    return 'Genres';
  }
  final id = genreIds.first;
  final label = kind == ContentType.movies
      ? MovieGenre.values
            .where((g) => g.id == id)
            .firstOrNull
            ?.localizedText(context)
      : TvGenre.values
            .where((g) => g.id == id)
            .firstOrNull
            ?.localizedText(context);
  return firstPlusMore(label ?? '', genreIds.length);
}

String ratingFilterLabel(double? minRating) =>
    minRating == null ? 'Rating' : '★ ${minRating.toStringAsFixed(1)}+';

String releaseDateFilterLabel(int? fromYear, int? toYear) {
  if (fromYear == null && toYear == null) {
    return 'Release date';
  }
  if (fromYear != null && toYear != null) {
    return fromYear == toYear ? '$fromYear' : '$fromYear-$toYear';
  }
  return fromYear != null ? '$fromYear+' : '≤ $toYear';
}

String runtimeFilterLabel(int? minRuntime, int? maxRuntime) {
  if (minRuntime == null && maxRuntime == null) {
    return 'Runtime';
  }
  if (minRuntime != null && maxRuntime != null) {
    return '$minRuntime–${maxRuntime}m';
  }
  return minRuntime != null ? '>$minRuntime m' : '<$maxRuntime m';
}

String studioFilterLabel(ContentType kind, DiscoverFilters filters) {
  final isMovie = kind == ContentType.movies;
  if (filters.studioIds.isEmpty) {
    return isMovie ? 'Studios' : 'Networks';
  }
  final list = isMovie
      ? StudioBottomSheet.movieStudios
      : StudioBottomSheet.tvNetworks;
  final id = filters.studioIds.first;
  final name = list.where((item) => item.$2 == id).firstOrNull?.$1;
  return firstPlusMore(name ?? 'Selected', filters.studioIds.length);
}
