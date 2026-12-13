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

    return PressFeedback(
      onTap: () {
        HapticFeedback.lightImpact();
        onTap();
      },
      pressedOpacity: 0.6,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: .spaceBetween,
        children: [
          AnimatedSwitcher(
            duration: Motion.resolve(context, Motion.quick),
            switchInCurve: Motion.enter,
            switchOutCurve: Motion.exit,
            child: Text(
              newestFirst ? local.newest : local.oldest,
              key: ValueKey(newestFirst),
              style: Theme.of(
                context,
              ).textTheme.labelMedium?.copyWith(color: colors.textSecondary),
            ),
          ),
          const SizedBox(width: Space.xsm),
          AnimatedRotation(
            turns: newestFirst ? 0 : 0.5,
            duration: Motion.resolve(context, Motion.short),
            curve: Motion.standard,
            child: Icon(
              Icons.swap_vert_rounded,
              size: 16,
              color: colors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
