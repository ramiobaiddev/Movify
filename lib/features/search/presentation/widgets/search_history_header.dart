import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/l10n/app_localizations.dart';

/// Header row for [SearchHistoryList] with the "History" title and
/// "clear all" action.
class SearchHistoryHeader extends StatelessWidget {
  const SearchHistoryHeader({super.key, required this.onClearAll});

  final VoidCallback onClearAll;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final l10n = AppLocalizations.of(context)!;
    final textTheme = Theme.of(context).textTheme;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          l10n.history,
          style: textTheme.titleMedium?.copyWith(color: colors.textPrimary),
        ),
        TextButton(
          onPressed: onClearAll,
          style: TextButton.styleFrom(
            padding: EdgeInsets.zero,
            minimumSize: Size.zero,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
          child: Text(
            l10n.clearAll,
            style: textTheme.labelMedium?.copyWith(
              color: colors.primaryDefault,
            ),
          ),
        ),
      ],
    );
  }
}
