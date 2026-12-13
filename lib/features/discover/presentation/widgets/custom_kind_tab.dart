import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';

class CustomKindTab extends StatelessWidget {
  const CustomKindTab({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final duration = Motion.resolve(context, Motion.short);
    final labelStyle = Theme.of(context).textTheme.titleSmall?.copyWith(
      color: selected ? colors.textPrimary : colors.textContrast,
    );

    return Semantics(
      button: true,
      selected: selected,
      child: PressFeedback(
        onTap: onTap,
        pressedOpacity: 0.75,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: Space.md),
              child: AnimatedDefaultTextStyle(
                duration: duration,
                curve: Motion.standard,
                style: labelStyle ?? const TextStyle(),
                child: Text(label),
              ),
            ),
            AnimatedContainer(
              duration: duration,
              curve: Motion.standard,
              height: 4,
              width: double.infinity,
              decoration: BoxDecoration(
                color: selected ? colors.primaryDefault : colors.surfaceDivider,
                borderRadius: BorderRadius.circular(Radii.full),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
