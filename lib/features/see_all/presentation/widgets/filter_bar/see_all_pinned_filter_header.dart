import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/core/utils/enums/content_type.dart';
import 'package:movify/features/see_all/presentation/widgets/filter_bar/see_all_filter_bar.dart';
import 'package:movify/shared/domain/entites/discover_filters.dart';

/// Pinned [SliverPersistentHeaderDelegate] for [SeeAllFilterBar].
class SeeAllPinnedFilterHeader extends SliverPersistentHeaderDelegate {
  const SeeAllPinnedFilterHeader({
    required this.kind,
    required this.filters,
    required this.onKindChanged,
    required this.onFiltersChanged,
  });

  static const double _extent = 56;

  final ContentType kind;
  final DiscoverFilters filters;
  final ValueChanged<ContentType> onKindChanged;
  final ValueChanged<DiscoverFilters> onFiltersChanged;

  @override
  double get minExtent => _extent;

  @override
  double get maxExtent => _extent;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    final colors = context.colors;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.surfacePrimary,
        border: overlapsContent
            ? Border(
                bottom: BorderSide(
                  color: colors.surfaceDivider.withValues(alpha: 0.4),
                ),
              )
            : null,
      ),
      child: Center(
        child: SeeAllFilterBar(
          kind: kind,
          filters: filters,
          onKindChanged: onKindChanged,
          onFiltersChanged: onFiltersChanged,
        ),
      ),
    );
  }

  @override
  bool shouldRebuild(covariant SeeAllPinnedFilterHeader oldDelegate) =>
      kind != oldDelegate.kind ||
      filters != oldDelegate.filters ||
      onKindChanged != oldDelegate.onKindChanged ||
      onFiltersChanged != oldDelegate.onFiltersChanged;
}
