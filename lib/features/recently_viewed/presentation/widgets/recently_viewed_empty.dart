import 'package:flutter/material.dart';
import 'package:movify/core/design_system/design_system.dart';

/// Shown when the history is empty, e.g. right after clearing it.
class RecentlyViewedEmpty extends StatelessWidget {
  const RecentlyViewedEmpty({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final text = Theme.of(context).textTheme;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(Space.x2xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.history_rounded, size: 40, color: colors.iconSecondary),
            const SizedBox(height: Space.lg),
            Text('Nothing viewed yet', style: text.titleMedium),
            const SizedBox(height: Space.sm),
            Text(
              'Movies and shows you open will show up here.',
              textAlign: TextAlign.center,
              style: text.bodyMedium?.copyWith(color: colors.textContrast),
            ),
          ],
        ),
      ),
    );
  }
}
