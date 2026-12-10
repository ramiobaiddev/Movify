import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/core/utils/enums/content_type.dart';
import 'package:movify/features/see_all/presentation/widgets/filter_bar/filter_chip_specs.dart';
import 'package:movify/features/see_all/presentation/widgets/filter_bar/see_all_filter_chip.dart';
import 'package:movify/features/see_all/presentation/widgets/filter_bar/see_all_media_switcher.dart';
import 'package:movify/shared/domain/entites/discover_filters.dart';

/// Movies/Series switch followed by one chip per filter. Opening a sheet and
/// applying its result happens via [buildFilterChipSpecs]; the screen only
/// receives the new filters.
class SeeAllFilterBar extends StatelessWidget {
  const SeeAllFilterBar({
    super.key,
    required this.kind,
    required this.filters,
    required this.onKindChanged,
    required this.onFiltersChanged,
  });

  final ContentType kind;
  final DiscoverFilters filters;
  final ValueChanged<ContentType> onKindChanged;
  final ValueChanged<DiscoverFilters> onFiltersChanged;

  @override
  Widget build(BuildContext context) {
    final specs = buildFilterChipSpecs(
      context,
      kind: kind,
      filters: filters,
      onFiltersChanged: onFiltersChanged,
    );

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: Space.lg),
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: Space.sm,
          children: [
            SeeAllMediaSwitcher(
              selectedKind: kind,
              onKindChanged: onKindChanged,
            ),
            for (final keyword in filters.keywords)
              AppChip(
                label: keyword.name,
                selected: true,
                outlined: true,
                onTap: () {
                  final newKeywords = Set.of(filters.keywords)..remove(keyword);
                  onFiltersChanged(filters.copyWith(keywords: newKeywords));
                },
                trailing: Icon(
                  Icons.close_rounded,
                  size: 16,
                  color: context.colors.textOnImage,
                ),
              ),
            for (final spec in specs)
              SeeAllFilterChip(
                label: spec.label,
                isSelected: spec.active,
                onTap: spec.onOpen,
                onClear: spec.active
                    ? () => onFiltersChanged(spec.cleared)
                    : null,
              ),
          ],
        ),
      ),
    );
  }
}
