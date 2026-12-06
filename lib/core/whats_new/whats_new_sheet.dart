import 'package:flutter/material.dart';
import 'package:movify/core/design_system/components/app_icon.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/core/whats_new/whats_new_feature_row.dart';
import 'package:movify/core/whats_new/whats_new_item.dart';

/// Shows the "Fresh in Movify" bottom sheet for the current release.
Future<void> showWhatsNewSheet(BuildContext context) {
  final colors = context.colors;

  return showModalBottomSheet<void>(
    context: context,
    useRootNavigator: true,
    isScrollControlled: true,
    backgroundColor: colors.surfaceBottomSheet,
    constraints: const BoxConstraints(),
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(Radii.xl)),
    ),
    builder: (_) => const WhatsNewSheet(),
  );
}

class WhatsNewSheet extends StatelessWidget {
  const WhatsNewSheet({super.key, this.items = currentWhatsNewItems});

  final List<WhatsNewItem> items;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textTheme = Theme.of(context).textTheme;

    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          Space.xl,
          Space.md,
          Space.xl,
          Space.xl,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: Space.xl),
            Row(
              mainAxisAlignment: .spaceBetween,
              children: [
                Entrance(
                  child: Text(
                    'Fresh in Movify',
                    style: textTheme.headlineSmall?.copyWith(
                      color: colors.textPrimary,
                    ),
                  ),
                ),
                const AppIcon(size: 64),
              ],
            ),
            const SizedBox(height: Space.x3xl),
            for (var i = 0; i < items.length; i++) ...[
              if (i > 0) const SizedBox(height: Space.xl),
              Entrance(
                index: i + 1,
                child: WhatsNewFeatureRow(item: items[i]),
              ),
            ],
            const SizedBox(height: Space.x2xl),
            Entrance(
              index: items.length + 1,
              child: AppButton(
                label: 'Got it',
                onPressed: () => Navigator.of(context).pop(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
