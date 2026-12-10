import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/components/press_feedback.dart';
import 'package:movify/core/design_system/tokens/app_colors.dart';
import 'package:movify/core/design_system/tokens/motion.dart';
import 'package:movify/core/design_system/tokens/radii.dart';
import 'package:movify/core/design_system/tokens/spacing.dart';

class KindChip extends StatelessWidget {
  const KindChip({super.key, required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Semantics(
      button: true,
      label: label,
      child: PressFeedback(
        onTap: onTap,
        pressedOpacity: 0.75,
        haptic: true,
        minHeight: 44,
        child: Center(
          widthFactor: 1,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: colors.surfaceGenre,
              borderRadius: BorderRadius.circular(Radii.full),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: Space.md,
                vertical: Space.xsm,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AnimatedSwitcher(
                    duration: Motion.resolve(context, Motion.short),
                    switchInCurve: Motion.enter,
                    switchOutCurve: Motion.exit,
                    child: Text(
                      label,
                      key: ValueKey(label),
                      style: Theme.of(context).textTheme.labelSmall,
                    ),
                  ),
                  const SizedBox(width: Space.xsm),
                  ExcludeSemantics(
                    child: Icon(
                      Icons.keyboard_arrow_down_rounded,
                      size: 18,
                      color: colors.iconPrimary,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
