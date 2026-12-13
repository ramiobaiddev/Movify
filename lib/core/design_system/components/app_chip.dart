import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/tokens/app_colors.dart';
import 'package:movify/core/design_system/tokens/motion.dart';
import 'package:movify/core/design_system/tokens/radii.dart';
import 'package:movify/core/design_system/tokens/spacing.dart';

/// One chip for every "pick this" control: genres, studios, presets and the
/// filter bar.
///
///  - [selected] fills the chip with the brand colour.
///  - [showCheck] adds a check mark while selected (multi-select chips).
///  - [trailing] replaces the check, e.g. a dropdown arrow or a clear button.
///  - [pill] uses fully rounded corners instead of [Radii.md].
///  - [outlined] drops the fill while not selected.
///
/// Inside an `Expanded` the label is centred; inside a `Wrap` it hugs its text.
class AppChip extends StatelessWidget {
  const AppChip({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
    this.showCheck = false,
    this.trailing,
    this.pill = false,
    this.outlined = false,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final bool showCheck;
  final Widget? trailing;
  final bool pill;
  final bool outlined;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final duration = Motion.resolve(context, Motion.quick);
    final radius = BorderRadius.circular(pill ? Radii.full : Radii.md);
    final textColor = selected ? colors.textOnImage : colors.textPrimary;
    final labelStyle = Theme.of(
      context,
    ).textTheme.labelMedium?.copyWith(color: textColor);

    final Widget? accessory = trailing != null
        ? Padding(
            key: ValueKey('trailing_$selected'),
            padding: const EdgeInsets.only(left: Space.xsm),
            child: trailing,
          )
        : (selected && showCheck
              ? Padding(
                  key: const ValueKey('check'),
                  padding: const EdgeInsets.only(left: Space.xsm),
                  child: Icon(Icons.check_rounded, size: 16, color: textColor),
                )
              : null);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          HapticFeedback.lightImpact();
          onTap();
        },
        borderRadius: radius,
        child: AnimatedContainer(
          duration: duration,
          curve: Motion.standard,
          padding: const EdgeInsets.symmetric(
            horizontal: Space.md,
            vertical: Space.sm,
          ),
          decoration: BoxDecoration(
            color: selected
                ? colors.surfaceGenreSelected
                : (outlined ? Colors.transparent : colors.surfaceGenre),
            borderRadius: radius,
            border: Border.all(
              color: selected
                  ? Colors.transparent
                  : colors.surfaceDivider.withValues(
                      alpha: outlined ? 0.6 : 0.3,
                    ),
            ),
          ),
          child: Center(
            widthFactor: 1,
            heightFactor: 1,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                AnimatedDefaultTextStyle(
                  duration: duration,
                  curve: Motion.standard,
                  style: labelStyle ?? const TextStyle(),
                  child: Text(label),
                ),
                AnimatedSwitcher(
                  duration: duration,
                  switchInCurve: Motion.enter,
                  switchOutCurve: Motion.exit,
                  child: accessory ?? const SizedBox.shrink(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
