import 'package:material_ui/material_ui.dart';
import 'package:movify/core/utils/enums/content_type.dart';
import 'package:movify/features/discover/core/enum/movie_genre.dart';
import 'package:movify/features/discover/core/enum/tv_genre.dart';
import 'package:movify/features/see_all/presentation/cubit/see_all_state.dart';
import 'package:movify/features/see_all/presentation/models/see_all_args.dart';
import 'package:movify/shared/domain/entites/keyword.dart';

/// True when [args] carries a hero banner and its initial keywords are still
/// present in [activeKeywords].
bool hasActiveSeeAllHero(SeeAllArgs args, Set<Keyword> activeKeywords) =>
    args.hero != null && args.filters.keywords.every(activeKeywords.contains);

/// Resolves the header title for [SeeAllViewBody].
String resolveSeeAllTitle(
  BuildContext context, {
  required SeeAllArgs args,
  required SeeAllState state,
  required bool keepHero,
}) {
  final unchanged = state.kind == args.kind && state.filters == args.filters;
  if (args.title != null && (unchanged || keepHero)) {
    return args.title!;
  }
  if (state.filters.genreIds.isNotEmpty) {
    final firstGenreId = state.filters.genreIds.first;
    final label = state.kind == ContentType.movies
        ? MovieGenre.values
              .where((g) => g.id == firstGenreId)
              .firstOrNull
              ?.localizedText(context)
        : TvGenre.values
              .where((g) => g.id == firstGenreId)
              .firstOrNull
              ?.localizedText(context);
    if (label != null) {
      return label;
    }
  }
  return state.kind == ContentType.movies ? 'Movies' : 'Series';
}
