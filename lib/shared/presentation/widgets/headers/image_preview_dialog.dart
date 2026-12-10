import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/shared/presentation/widgets/headers/header_circle_action.dart';

/// Opens a full-screen pinch-to-zoom preview for a poster or episode still.
Future<void> showImagePreview(
  BuildContext context, {
  required String imageUrl,
  Object? heroTag,
}) => showGeneralDialog<void>(
  context: context,
  barrierDismissible: true,
  barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
  barrierColor: context.colors.surfacePrimary.withValues(alpha: 0.94),
  transitionDuration: Motion.resolve(context, Motion.short),
  pageBuilder: (dialogContext, _, _) => _ImagePreviewPage(
    imageUrl: imageUrl,
    heroTag: heroTag,
  ),
  transitionBuilder: (context, animation, _, child) => FadeTransition(
    opacity: CurvedAnimation(parent: animation, curve: Motion.enter),
    child: child,
  ),
);

class _ImagePreviewPage extends StatelessWidget {
  const _ImagePreviewPage({required this.imageUrl, this.heroTag});

  final String imageUrl;
  final Object? heroTag;

  @override
  Widget build(BuildContext context) {
    final image = CachedNetworkImage(
      imageUrl: imageUrl,
      fit: BoxFit.contain,
      errorWidget: (_, _, _) => const SizedBox.shrink(),
    );

    return Material(
      type: MaterialType.transparency,
      child: Stack(
        fit: StackFit.expand,
        children: [
          GestureDetector(
            onTap: () => Navigator.of(context).pop(),
            behavior: HitTestBehavior.opaque,
            child: InteractiveViewer(
              minScale: 1,
              maxScale: 4,
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.all(Space.lg),
                  child: heroTag == null
                      ? image
                      : Hero(tag: heroTag!, child: image),
                ),
              ),
            ),
          ),
          PositionedDirectional(
            top: MediaQuery.paddingOf(context).top + Space.sm,
            end: Space.lg,
            child: HeaderCircleAction(
              icon: Icons.close_rounded,
              label: MaterialLocalizations.of(context).closeButtonTooltip,
              onTap: () => Navigator.of(context).pop(),
            ),
          ),
        ],
      ),
    );
  }
}
