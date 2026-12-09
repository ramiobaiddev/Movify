import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/l10n/app_localizations.dart';

/// "Newest ⇅" / "Oldest ⇅" text button that flips a list's order.
class SortToggle extends StatelessWidget {
  const SortToggle({super.key, required this.newestFirst, required this.onTap});

  final bool newestFirst;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final local = AppLocalizations.of(context)!;

    return GestureDetector(
      onTap: () {
        HapticFeedback.lightImpact();
        onTap();
      },
      behavior: HitTestBehavior.opaque,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: .spaceBetween,
        children: [
          Text(
            newestFirst ? local.newest : local.oldest,
            style: Theme.of(
              context,
            ).textTheme.labelMedium?.copyWith(color: colors.textSecondary),
          ),
          const SizedBox(width: Space.xsm),
          Icon(Icons.swap_vert_rounded, size: 16, color: colors.textSecondary),
        ],
      ),
    );
  }
}
