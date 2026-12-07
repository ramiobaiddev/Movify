import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/tokens/app_colors.dart';
import 'package:movify/core/design_system/tokens/radii.dart';
import 'package:movify/core/design_system/tokens/spacing.dart';
import 'package:movify/l10n/app_localizations.dart';

/// Neutral chip on reminders made by following a favorite series.
class FollowingTag extends StatelessWidget {
  const FollowingTag({super.key});

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      color: context.colors.surfaceContainerTonal,
      borderRadius: BorderRadius.circular(Radii.sm),
    ),
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: Space.sm),
      child: Text(AppLocalizations.of(context)!.following, style: Theme.of(context).textTheme.labelSmall),
    ),
  );
}
