import 'package:material_ui/material_ui.dart';
import 'package:movify/core/utils/enums/content_type.dart';
import 'package:movify/features/see_all/presentation/widgets/filter_bar/filter_chip_labels.dart';
import 'package:movify/features/see_all/presentation/widgets/sheets/genre_bottom_sheet.dart';
import 'package:movify/features/see_all/presentation/widgets/sheets/language_bottom_sheet.dart';
import 'package:movify/features/see_all/presentation/widgets/sheets/rating_bottom_sheet.dart';
import 'package:movify/features/see_all/presentation/widgets/sheets/release_date_bottom_sheet.dart';
import 'package:movify/features/see_all/presentation/widgets/sheets/runtime_bottom_sheet.dart';
import 'package:movify/features/see_all/presentation/widgets/sheets/studio_bottom_sheet.dart';
import 'package:movify/l10n/app_localizations.dart';
import 'package:movify/shared/domain/entites/discover_filters.dart';

/// One chip of [SeeAllFilterBar]: label, active flag, sheet opener, and the
/// filters with this value cleared.
class FilterChipSpec {
  const FilterChipSpec({
    required this.label,
    required this.active,
    required this.onOpen,
    required this.cleared,
  });

  final String label;
  final bool active;
  final VoidCallback onOpen;
  final DiscoverFilters cleared;
}

/// Builds the ordered filter chip specs for [SeeAllFilterBar].
List<FilterChipSpec> buildFilterChipSpecs(
  BuildContext context, {
  required ContentType kind,
  required DiscoverFilters filters,
  required ValueChanged<DiscoverFilters> onFiltersChanged,
}) => [
  FilterChipSpec(
    label: genreFilterLabel(context, kind, filters.genreIds),
    active: filters.genreIds.isNotEmpty,
    cleared: filters.copyWith(genreIds: const {}, anyGenre: false),
    onOpen: () => GenreBottomSheet.show(
      context,
      kind: kind,
      initialGenreIds: filters.genreIds,
      onApply: (ids) =>
          onFiltersChanged(filters.copyWith(genreIds: ids, anyGenre: false)),
    ),
  ),
  FilterChipSpec(
    label: ratingFilterLabel(context, filters.minRating),
    active: filters.minRating != null,
    cleared: filters.copyWith(minRating: () => null),
    onOpen: () => RatingBottomSheet.show(
      context,
      selectedRating: filters.minRating,
      onSelectRating: (r) =>
          onFiltersChanged(filters.copyWith(minRating: () => r)),
    ),
  ),
  FilterChipSpec(
    label: releaseDateFilterLabel(context, filters.fromYear, filters.toYear),
    active: filters.fromYear != null || filters.toYear != null,
    cleared: filters.copyWith(fromYear: () => null, toYear: () => null),
    onOpen: () => ReleaseDateBottomSheet.show(
      context,
      fromYear: filters.fromYear,
      toYear: filters.toYear,
      onSelectYears: (from, to) => onFiltersChanged(
        filters.copyWith(fromYear: () => from, toYear: () => to),
      ),
    ),
  ),
  FilterChipSpec(
    label: filters.languageCode == null
        ? AppLocalizations.of(context)!.language
        : LanguageBottomSheet.nameFor(filters.languageCode!),
    active: filters.languageCode != null,
    cleared: filters.copyWith(languageCode: () => null),
    onOpen: () => LanguageBottomSheet.show(
      context,
      selectedLanguage: filters.languageCode,
      onSelectLanguage: (code) =>
          onFiltersChanged(filters.copyWith(languageCode: () => code)),
    ),
  ),
  FilterChipSpec(
    label: runtimeFilterLabel(context, filters.minRuntime, filters.maxRuntime),
    active: filters.minRuntime != null || filters.maxRuntime != null,
    cleared: filters.copyWith(minRuntime: () => null, maxRuntime: () => null),
    onOpen: () => RuntimeBottomSheet.show(
      context,
      minRuntime: filters.minRuntime,
      maxRuntime: filters.maxRuntime,
      onSelectRuntime: (min, max) => onFiltersChanged(
        filters.copyWith(minRuntime: () => min, maxRuntime: () => max),
      ),
    ),
  ),
  FilterChipSpec(
    label: studioFilterLabel(context, kind, filters),
    active: filters.studioIds.isNotEmpty,
    cleared: filters.copyWith(studioIds: const {}),
    onOpen: () => StudioBottomSheet.show(
      context,
      kind: kind,
      initialStudioIds: filters.studioIds,
      onApply: (ids) => onFiltersChanged(filters.copyWith(studioIds: ids)),
    ),
  ),
];
