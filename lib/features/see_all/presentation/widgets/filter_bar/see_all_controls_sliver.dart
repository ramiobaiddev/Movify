import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/core/utils/enums/content_type.dart';
import 'package:movify/features/see_all/presentation/widgets/filter_bar/see_all_pinned_filter_header.dart';
import 'package:movify/features/see_all/presentation/widgets/sheets/sort_bottom_sheet.dart';
import 'package:movify/features/see_all/presentation/widgets/sort_row/see_all_sort_row.dart';
import 'package:movify/shared/domain/entites/discover_filters.dart';

/// Filter chips bar and sort row grouped as a sliver for [SeeAllViewBody].
class SeeAllControlsSliver extends StatelessWidget {
  const SeeAllControlsSliver({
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
  Widget build(BuildContext context) => SliverMainAxisGroup(
    slivers: [
      const SliverToBoxAdapter(child: SizedBox(height: Space.sm)),
      SliverPersistentHeader(
        pinned: true,
        delegate: SeeAllPinnedFilterHeader(
          kind: kind,
          filters: filters,
          onKindChanged: onKindChanged,
          onFiltersChanged: onFiltersChanged,
        ),
      ),
      const SliverToBoxAdapter(child: SizedBox(height: Space.sm)),
      SliverToBoxAdapter(
        child: SeeAllSortRow(
          sort: filters.sort,
          onTap: () => SortBottomSheet.show(
            context,
            kind: kind,
            selectedSort: filters.sort,
            onSelectSort: (newSort) =>
                onFiltersChanged(filters.copyWith(sort: newSort)),
          ),
        ),
      ),
    ],
  );
}
