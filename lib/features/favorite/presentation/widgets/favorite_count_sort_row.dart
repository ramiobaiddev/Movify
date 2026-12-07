import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/core/utils/enums/content_type.dart';
import 'package:movify/features/favorite/presentation/models/favorite_sort.dart';
import 'package:movify/l10n/app_localizations.dart';

/// Item count and sort selector at the top of a favorites tab.
class FavoriteCountSortRow extends StatelessWidget {
  const FavoriteCountSortRow({
    super.key,
    required this.kind,
    required this.count,
    required this.sort,
    required this.onSortTap,
  });

  final ContentType kind;
  final int count;
  final FavoriteSort sort;
  final VoidCallback onSortTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textTheme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context)!;
    final noun = kind == ContentType.movies
        ? (count == 1 ? l10n.movie : l10n.movies)
        : l10n.series;

    return Padding(
      padding: const EdgeInsets.all(Space.lg),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            '$count $noun',
            style: textTheme.titleMedium?.copyWith(color: colors.textContrast),
          ),
          GestureDetector(
            onTap: onSortTap,
            behavior: HitTestBehavior.opaque,
            child: Row(
              spacing: Space.sm,
              children: [
                Text(
                  sort.localizedLabel(l10n),
                  style: textTheme.labelSmall?.copyWith(
                    color: colors.textSecondary,
                  ),
                ),
                Icon(
                  Icons.swap_vert_rounded,
                  color: colors.primary300,
                  size: 24,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
