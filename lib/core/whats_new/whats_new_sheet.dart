import 'package:flutter/material.dart';
import 'package:movify/core/design_system/components/app_icon.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/core/whats_new/whats_new_feature_row.dart';
import 'package:movify/core/whats_new/whats_new_handle.dart';
import 'package:movify/core/whats_new/whats_new_item.dart';
import 'package:movify/l10n/app_localizations.dart';

/// Width from which the sheet becomes a centered card instead of a bottom sheet.
const double _wideBreakpoint = 600;
const double _cardMaxWidth = 520;
const double _sheetMaxHeightFactor = 0.85;

/// Shows the "Fresh in Movify" release notes.
///
/// Phones get a bottom sheet. Tablets get a centered card, because a sheet
/// stretched edge to edge on a wide screen leaves lines far too long to read.
Future<void> showWhatsNewSheet(BuildContext context) {
  final colors = context.colors;
  final size = MediaQuery.sizeOf(context);

  if (size.width >= _wideBreakpoint) {
    return showDialog<void>(
      context: context,
      useRootNavigator: true,
      builder: (_) => Dialog(
        backgroundColor: colors.surfaceBottomSheet,
        insetPadding: const EdgeInsets.all(Space.xl),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(Radii.xl)),
        ),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: _cardMaxWidth),
          child: const WhatsNewSheet(asCard: true),
        ),
      ),
    );
  }

  return showModalBottomSheet<void>(
    context: context,
    useRootNavigator: true,
    isScrollControlled: true,
    backgroundColor: colors.surfaceBottomSheet,
    constraints: BoxConstraints(maxHeight: size.height * _sheetMaxHeightFactor),
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(Radii.xl)),
    ),
    builder: (_) => const WhatsNewSheet(),
  );
}

/// Release notes content. The list scrolls; the "Got it" button stays pinned.
class WhatsNewSheet extends StatelessWidget {
  const WhatsNewSheet({super.key, this.items, this.asCard = false});

  final List<WhatsNewItem>? items;

  /// True when shown inside a centered card (no drag handle, more top room).
  final bool asCard;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textTheme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context)!;
    final resolvedItems = items ?? localizedWhatsNewItems(l10n);

    return SafeArea(
      top: false,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (asCard)
            const SizedBox(height: Space.xl)
          else
            const WhatsNewHandle(),
          Flexible(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(
                Space.xl,
                Space.lg,
                Space.xl,
                Space.lg,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: .spaceBetween,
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
                      const SizedBox(width: Space.lg),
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
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(
              Space.xl,
              Space.sm,
              Space.xl,
              Space.xl,
            ),
            child: Entrance(
              index: resolvedItems.length + 1,
              child: AppButton(
                label: l10n.whatsNewGotIt,
                onPressed: () => Navigator.of(context).pop(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
