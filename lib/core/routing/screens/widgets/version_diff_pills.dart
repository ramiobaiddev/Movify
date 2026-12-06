import 'package:flutter/material.dart';
import 'package:movify/core/design_system/design_system.dart';

/// Displays the current app version vs. required minimum version as pills.
class VersionDiffPills extends StatelessWidget {
  const VersionDiffPills({
    super.key,
    required this.currentVersion,
    required this.requiredVersion,
  });

  final String currentVersion;
  final String requiredVersion;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textTheme = Theme.of(context).textTheme;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _VersionPill(
          label: currentVersion,
          backgroundColor: colors.surfaceContainerTonal,
          textColor: colors.textSecondary,
          textStyle: textTheme.labelMedium,
        ),
        const SizedBox(width: Space.md),
        Icon(
          Icons.arrow_forward_rounded,
          size: 20,
          color: colors.primary300,
        ),
        const SizedBox(width: Space.md),
        _VersionPill(
          label: requiredVersion,
          backgroundColor: colors.primaryDefault,
          textColor: colors.textOnImage,
          textStyle: textTheme.labelMedium,
        ),
      ],
    );
  }
}

class _VersionPill extends StatelessWidget {
  const _VersionPill({
    required this.label,
    required this.backgroundColor,
    required this.textColor,
    required this.textStyle,
  });

  final String label;
  final Color backgroundColor;
  final Color textColor;
  final TextStyle? textStyle;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(Radii.full),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: Space.md,
          vertical: Space.sm,
        ),
        child: Text(
          label,
          style: textStyle?.copyWith(color: textColor),
        ),
      ),
    );
  }
}
