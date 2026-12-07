import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/tokens/app_colors.dart';
import 'package:movify/core/design_system/tokens/radii.dart';

class StepperButton extends StatelessWidget {
  const StepperButton({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Semantics(
      button: true,
      enabled: onTap != null,
      label: label,
      child: Opacity(
        opacity: onTap == null ? 0.42 : 1,
        child: GestureDetector(
          onTap: onTap,
          behavior: HitTestBehavior.opaque,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: colors.surfaceGenre,
              borderRadius: BorderRadius.circular(Radii.lg),
            ),
            child: SizedBox.square(
              dimension: 48,
              child: Icon(icon, size: 24, color: colors.iconPrimary),
            ),
          ),
        ),
      ),
    );
  }
}
