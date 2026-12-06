import 'package:flutter/material.dart';
import 'package:movify/core/design_system/components/app_icon.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/core/whats_new/whats_new_feature_row.dart';
import 'package:movify/core/whats_new/whats_new_item.dart';
import 'package:movify/l10n/app_localizations.dart';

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
  const WhatsNewSheet({super.key, this.items});

  final List<WhatsNewItem>? items;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textTheme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context)!;
    final resolvedItems = items ?? localizedWhatsNewItems(l10n);

    return SafeArea(
      top: false,
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            Space.xl,
            Space.md,
            Space.xl,
            Space.xl,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: Space.xl),
              Row(
                children: [
                  Expanded(
                    child: Entrance(
                      child: Text(
                        l10n.whatsNewTitle,
                        style: textTheme.headlineSmall?.copyWith(
                          color: colors.textPrimary,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: Space.md),
                  const AppIcon(size: 48),
                ],
              ),
            const SizedBox(height: Space.xl),
            for (var i = 0; i < resolvedItems.length; i++) ...[
              if (i > 0) const SizedBox(height: Space.xl),
              Entrance(
                index: i + 1,
                child: WhatsNewFeatureRow(item: resolvedItems[i]),
              ),
            ],
            const SizedBox(height: Space.x2xl),
            Entrance(
              index: resolvedItems.length + 1,
              child: AppButton(
                label: l10n.whatsNewGotIt,
                onPressed: () => Navigator.of(context).pop(),
              ),
            ),
          ],
        ),
      ),
      ),
    );
  }
}
