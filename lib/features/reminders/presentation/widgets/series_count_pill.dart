import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';

/// Expand/collapse badge showing how many additional upcoming episodes a
/// series has beyond the next one.
class SeriesCountPill extends StatelessWidget {
  const SeriesCountPill({super.key, required this.count, required this.open});

  final int count;
  final bool open;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      color: context.colors.surfaceContainerTonal,
      borderRadius: BorderRadius.circular(Radii.full),
    ),
    child: Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: Space.sm,
        vertical: Space.xsm,
      ),
      child: Column(
        children: [
          Text('+$count', style: Theme.of(context).textTheme.labelSmall),
          AnimatedRotation(
            turns: open ? 0.5 : 0,
            duration: Motion.resolve(context, Motion.short),
            curve: Motion.standard,
            child: Icon(
              Icons.keyboard_arrow_down,
              size: 16,
              color: context.colors.iconPrimary,
            ),
          ),
        ],
      ),
    ),
  );
}
