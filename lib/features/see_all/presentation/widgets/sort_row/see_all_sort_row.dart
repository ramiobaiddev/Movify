import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/l10n/app_localizations.dart';
import 'package:movify/shared/domain/enums/discover_sort.dart';

/// Right-aligned sort indicator matching Figma node 785:10104.
class SeeAllSortRow extends StatelessWidget {
  const SeeAllSortRow({super.key, required this.sort, required this.onTap});

  final DiscoverSort sort;
  final VoidCallback onTap;

  String _label(AppLocalizations l10n) => switch (sort) {
    DiscoverSort.popularityDesc ||
    DiscoverSort.popularityAsc => l10n.popularity,
    DiscoverSort.ratingDesc || DiscoverSort.ratingAsc => l10n.rating,
    DiscoverSort.releaseDateDesc => '${l10n.releaseDate} (${l10n.newest})',
    DiscoverSort.releaseDateAsc => '${l10n.releaseDate} (${l10n.oldest})',
    DiscoverSort.revenueDesc || DiscoverSort.revenueAsc => l10n.revenue,
  };

  IconData get _icon => sort.isAscending
      ? Icons.arrow_downward_rounded
      : Icons.arrow_upward_rounded;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textTheme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context)!;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: Space.lg),
      child: Align(
        alignment: AlignmentDirectional.centerEnd,
        child: Semantics(
          button: true,
          label: _label(l10n),
          child: Material(
            type: MaterialType.transparency,
            child: InkWell(
              onTap: onTap,
              borderRadius: BorderRadius.circular(Radii.md),
              child: ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 44),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: Space.sm),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        _label(l10n),
                        style: textTheme.labelMedium?.copyWith(
                          color: colors.textContrast,
                        ),
                      ),
                      const SizedBox(width: Space.xsm),
                      Icon(_icon, size: 16, color: colors.textContrast),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
