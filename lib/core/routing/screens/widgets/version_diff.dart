import 'package:flutter/material.dart';
import 'package:movify/core/design_system/design_system.dart';

/// "1.2.0 -> 1.4.0": the installed version next to the one needed. The arrow
/// turns around for right-to-left languages.
class VersionDiff extends StatelessWidget {
  const VersionDiff({super.key, required this.from, required this.to});

  final String from;
  final String to;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: Space.md,
      children: [
        VersionChip(
          label: from,
          background: colors.surfaceContainerTonal,
          foreground: colors.textSecondary,
        ),
        Icon(
          Icons.arrow_forward_rounded,
          size: 20,
          color: colors.textSecondary,
        ),
        VersionChip(
          label: to,
          background: colors.primaryDefault,
          foreground: colors.textOnImage,
        ),
      ],
    );
  }
}

/// One pill in a [VersionDiff].
class VersionChip extends StatelessWidget {
  const VersionChip({
    super.key,
    required this.label,
    required this.background,
    required this.foreground,
  });

  final String label;
  final Color background;
  final Color foreground;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      color: background,
      borderRadius: BorderRadius.circular(Radii.full),
    ),
    child: Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: Space.lg,
        vertical: Space.sm,
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelLarge?.copyWith(
          color: foreground,
        ),
      ),
    ),
  );
}
