import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/core/utils/enums/content_type.dart';
import 'package:movify/features/see_all/presentation/widgets/filter_bar/pill_item.dart';
import 'package:movify/l10n/app_localizations.dart';

/// Segmented pill switcher for Movies vs Series matching Figma node 785:10087.
class SeeAllMediaSwitcher extends StatelessWidget {
  const SeeAllMediaSwitcher({
    super.key,
    required this.selectedKind,
    required this.onKindChanged,
  });

  final ContentType selectedKind;
  final ValueChanged<ContentType> onKindChanged;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final l10n = AppLocalizations.of(context)!;

    return ConstrainedBox(
      constraints: const BoxConstraints(minWidth: 126),
      child: IntrinsicWidth(
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: colors.surfaceContainerTonal,
            borderRadius: BorderRadius.circular(Radii.md),
            border: Border.all(
              color: colors.surfaceDivider.withValues(alpha: 0.6),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(2),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: Space.xsm,
              children: [
                Expanded(
                  child: PillItem(
                    title: l10n.movies,
                    isSelected: selectedKind == ContentType.movies,
                    onTap: () => onKindChanged(ContentType.movies),
                  ),
                ),
                Expanded(
                  child: PillItem(
                    title: l10n.series,
                    isSelected: selectedKind == ContentType.series,
                    onTap: () => onKindChanged(ContentType.series),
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
