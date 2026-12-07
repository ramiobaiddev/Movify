import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/l10n/app_localizations.dart';

/// Empty state displayed when no items match the See All query or filters.
class SeeAllEmptyState extends StatelessWidget {
  const SeeAllEmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textTheme = Theme.of(context).textTheme;
    final local = AppLocalizations.of(context)!;
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: Space.x2xl,
          vertical: Space.x4xl,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.search_off, size: 96, color: colors.iconPrimary),
            const SizedBox(height: Space.xl),
            Text(
              local.noResultsFound,
              textAlign: TextAlign.center,
              style: textTheme.titleMedium,
            ),
            const SizedBox(height: Space.sm),
          ],
        ),
      ),
    );
  }
}
