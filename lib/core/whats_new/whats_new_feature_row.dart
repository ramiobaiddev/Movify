import 'package:flutter/material.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/core/whats_new/whats_new_item.dart';

/// Single feature highlight row inside [WhatsNewSheet].
class WhatsNewFeatureRow extends StatelessWidget {
  const WhatsNewFeatureRow({super.key, required this.item});

  final WhatsNewItem item;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textTheme = Theme.of(context).textTheme;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: colors.surfaceContainerTonal,
            borderRadius: const BorderRadius.all(Radius.circular(Radii.md)),
          ),
          child: Icon(item.icon, size: 22, color: colors.iconSecondary),
        ),
        const SizedBox(width: Space.lg),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                item.title,
                style: textTheme.titleMedium?.copyWith(
                  color: colors.textPrimary,
                ),
              ),
              const SizedBox(height: Space.xsm),
              Text(
                item.subtitle,
                style: textTheme.bodyMedium?.copyWith(
                  color: colors.textContrast,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
