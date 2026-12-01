import 'package:flutter/material.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/shared/presentation/widgets/common/section_title.dart';

/// Horizontal timeline cards for the "Travel Through Time" decade filter.
class DecadesSection extends StatelessWidget {
  const DecadesSection({
    super.key,
    required this.decades,
    required this.onTap,
  });

  final List<int> decades;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const SectionTitle('Travel Through Time'),
      const SizedBox(height: Space.lg),
      SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        child: Row(
          spacing: Space.md,
          children: [
            for (var i = 0; i < decades.length; i++)
              _DecadeCard(
                decade: decades[i],
                isLatest: i == 0,
                onTap: () => onTap(i),
              ),
          ],
        ),
      ),
    ],
  );
}

class _DecadeCard extends StatelessWidget {
  const _DecadeCard({
    required this.decade,
    required this.isLatest,
    required this.onTap,
  });

  final int decade;
  final bool isLatest;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textTheme = Theme.of(context).textTheme;
    final range = isLatest ? '$decade–Now' : '$decade–${decade + 9}';

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minWidth: 108),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: colors.surfaceContainerTonal,
            borderRadius: BorderRadius.circular(Radii.md),
            border: Border.all(
              color: colors.surfaceDivider.withValues(alpha: 0.6),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: Space.lg,
              vertical: Space.md,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    DecoratedBox(
                      decoration: BoxDecoration(
                        color: colors.primaryDefault,
                        shape: BoxShape.circle,
                      ),
                      child: const SizedBox.square(dimension: 6),
                    ),
                    const SizedBox(width: Space.sm),
                    Text(
                      '${decade}s',
                      style: textTheme.titleSmall?.copyWith(
                        color: colors.textPrimary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: Space.xsm),
                Text(
                  range,
                  style: textTheme.bodySmall?.copyWith(
                    color: colors.textContrast,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
