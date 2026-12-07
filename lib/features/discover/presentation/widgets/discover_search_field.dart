import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/l10n/app_localizations.dart';

/// Looks like a search input but is a button: a tap opens the search screen.
class DiscoverSearchField extends StatelessWidget {
  const DiscoverSearchField({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final local = AppLocalizations.of(context)!;

    return Semantics(
      button: true,
      label: local.discoverSearchHint,
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: DecoratedBox(
          decoration: BoxDecoration(
            border: Border.all(color: colors.textPrimary, width: 2),
            borderRadius: BorderRadius.circular(Radii.lg),
          ),
          child: Padding(
            padding: const EdgeInsets.all(Space.lg),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    local.discoverSearchHint,
                    maxLines: 1,
                    overflow: .ellipsis,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: colors.textContrast,
                    ),
                  ),
                ),
                Icon(Icons.search_rounded, size: 24, color: colors.iconPrimary),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
