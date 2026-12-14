import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/features/details/presentation/widgets/common/trailer_overlay_geometry.dart';
import 'package:movify/l10n/app_localizations.dart';

/// Compact header bar above the 16:9 mini-player so controls never overlap
/// the YouTube embed itself.
class TrailerChromeBar extends StatelessWidget {
  const TrailerChromeBar({
    super.key,
    required this.title,
    required this.onExpand,
    required this.onClose,
  });

  final String title;
  final VoidCallback onExpand;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textTheme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context);
    final closeLabel = l10n?.close ?? 'Close';
    final expandLabel = l10n?.expandTrailer ?? 'Expand trailer';

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.surfaceBottomSheet,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(Radii.md)),
      ),
      child: SizedBox(
        height: TrailerOverlayGeometry.miniChromeHeight,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: Space.sm),
          child: Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: onExpand,
                  behavior: HitTestBehavior.opaque,
                  child: Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.labelSmall?.copyWith(
                      color: colors.textPrimary,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: Space.xsm),
              Semantics(
                button: true,
                label: expandLabel,
                child: PressFeedback(
                  onTap: onExpand,
                  pressedOpacity: 0.6,
                  child: Padding(
                    padding: const EdgeInsets.all(Space.xsm),
                    child: Icon(
                      Icons.open_in_full_rounded,
                      size: 16,
                      color: colors.iconPrimary,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: Space.xsm),
              Semantics(
                button: true,
                label: closeLabel,
                child: PressFeedback(
                  onTap: onClose,
                  pressedOpacity: 0.6,
                  child: Padding(
                    padding: const EdgeInsets.all(Space.xsm),
                    child: Icon(
                      Icons.close_rounded,
                      size: 16,
                      color: colors.iconPrimary,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
