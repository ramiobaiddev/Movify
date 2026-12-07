import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/tokens/app_colors.dart';
import 'package:movify/core/design_system/tokens/radii.dart';
import 'package:movify/core/design_system/tokens/spacing.dart';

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

    return Semantics(
      button: true,
      selected: selected,
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: Space.md),
              child: Text(
                label,
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  color: selected ? colors.textPrimary : colors.textContrast,
                ),
              ),
            ),
            DecoratedBox(
              decoration: BoxDecoration(
                color: selected ? colors.primaryDefault : colors.surfaceDivider,
                borderRadius: BorderRadius.circular(Radii.full),
              ),
              child: const SizedBox(height: 4, width: double.infinity),
            ),
          ],
        ),
      ),
    );
  }
}
