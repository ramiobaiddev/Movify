import 'package:flutter/material.dart';
import 'package:movify/core/design_system/design_system.dart';

/// Shown when no release is being followed.
class ComingUpEmpty extends StatelessWidget {
  const ComingUpEmpty({super.key});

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
            Icon(
              Icons.notifications_none_rounded,
              size: 40,
              color: colors.iconSecondary,
            ),
            const SizedBox(height: Space.lg),
            Text('No reminders yet', style: text.titleMedium),
            const SizedBox(height: Space.sm),
            Text(
              'Tap Remind me on an upcoming movie or episode and it will show up here.',
              textAlign: TextAlign.center,
              style: text.bodyMedium?.copyWith(color: colors.textContrast),
            ),
          ],
        ),
      ),
    );
  }
}
