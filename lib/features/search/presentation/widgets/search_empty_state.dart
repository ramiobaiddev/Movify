import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/l10n/app_localizations.dart';

/// Empty state shown when TMDB search yields no results matching Figma node `784:9159`.
class SearchEmptyState extends StatelessWidget {
  const SearchEmptyState({
    super.key,
    this.title,
    this.message,
  });

  final String? title;
  final String? message;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final l10n = AppLocalizations.of(context)!;
    final textTheme = Theme.of(context).textTheme;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(Space.xl),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.search_off_outlined,
              color: context.colors.iconPrimary,
              size: 96,
            ),
            const SizedBox(height: Space.lg),
            Text(
              title ?? l10n.noResultsFound,
              style: textTheme.titleMedium?.copyWith(color: colors.textPrimary),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: Space.sm),
            Text(
              message ?? l10n.searchEmptyMessage,
              style: textTheme.bodySmall?.copyWith(color: colors.textContrast),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
