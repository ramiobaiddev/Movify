import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/components/count_badge.dart';
import 'package:movify/core/design_system/components/press_feedback.dart';
import 'package:movify/core/design_system/tokens/app_colors.dart';
import 'package:movify/core/design_system/tokens/motion.dart';
import 'package:movify/core/design_system/tokens/radii.dart';
import 'package:movify/core/design_system/tokens/spacing.dart';

class PillItem extends StatelessWidget {
  const PillItem({
    super.key,
    required this.title,
    required this.isSelected,
    required this.onTap,
    this.badgeCount = 0,
  });

  final String title;
  final bool isSelected;
  final VoidCallback onTap;

  /// A number next to the title, e.g. unread items. Nothing when 0.
  final int badgeCount;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textTheme = Theme.of(context).textTheme;
    final duration = Motion.resolve(context, Motion.short);
    final labelStyle = textTheme.labelMedium?.copyWith(
      color: isSelected ? colors.textOnImage : colors.textContrast,
    );

    return PressFeedback(
      onTap: onTap,
      pressedOpacity: 0.75,
      child: AnimatedContainer(
        duration: duration,
        curve: Motion.standard,
        padding: const EdgeInsets.symmetric(
          horizontal: Space.md,
          vertical: Space.xsm,
        ),
        decoration: BoxDecoration(
          color: isSelected ? colors.surfaceGenreSelected : Colors.transparent,
          borderRadius: BorderRadius.circular(Radii.md),
        ),
        alignment: Alignment.center,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: Space.sm,
          children: [
            Flexible(
              child: AnimatedDefaultTextStyle(
                duration: duration,
                curve: Motion.standard,
                style: labelStyle ?? const TextStyle(),
                maxLines: 1,
                softWrap: false,
                child: Text(title),
              ),
            ),
            if (badgeCount > 0) CountBadge(count: badgeCount),
          ],
        ),
      ),
    );
  }
}
