import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/constants/assets.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/l10n/app_localizations.dart';

/// Empty state when user has no recent searches matching Figma node `784:9152`.
class SearchHistoryEmptyState extends StatelessWidget {
  const SearchHistoryEmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final l10n = AppLocalizations.of(context)!;
    final textTheme = Theme.of(context).textTheme;

    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: Space.xl),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(Assets.manSitIcon, width: 92, height: 92),
            const SizedBox(height: Space.lg),
            Text(
              l10n.searchHistoryEmptyTitle,
              style: textTheme.titleMedium?.copyWith(color: colors.textPrimary),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: Space.sm),
            Text(
              l10n.searchHistoryEmptyMessage,
              style: textTheme.bodySmall?.copyWith(color: colors.textContrast),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
