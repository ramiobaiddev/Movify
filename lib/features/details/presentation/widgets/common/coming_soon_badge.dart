import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/tokens/app_colors.dart';
import 'package:movify/core/design_system/tokens/radii.dart';
import 'package:movify/core/design_system/tokens/spacing.dart';
import 'package:movify/l10n/app_localizations.dart';

class ComingSoonBadge extends StatelessWidget {
  const ComingSoonBadge({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final local = AppLocalizations.of(context)!;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.surfaceSuccess,
        borderRadius: BorderRadius.circular(Radii.full),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: Space.sm,
          vertical: Space.xsm,
        ),
        child: Text(
          local.comingSoon,
          style: Theme.of(
            context,
          ).textTheme.labelSmall?.copyWith(color: colors.textOnImage),
        ),
      ),
    );
  }
}
