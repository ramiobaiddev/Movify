import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/components/press_feedback.dart';
import 'package:movify/core/design_system/tokens/app_colors.dart';
import 'package:movify/core/design_system/tokens/radii.dart';
import 'package:movify/core/design_system/tokens/spacing.dart';

class OutlinedFilterButton extends StatelessWidget {
  const OutlinedFilterButton({
    super.key,
    required this.label,
    required this.onTap,
  });

  static const double _height = 44;

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return PressFeedback(
      onTap: onTap,
      child: DecoratedBox(
        decoration: BoxDecoration(
          border: Border.all(color: colors.primaryDefault),
          borderRadius: BorderRadius.circular(Radii.sm),
        ),
        child: SizedBox(
          height: _height,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: Space.md),
            child: Center(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(fontWeight: .w600),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
