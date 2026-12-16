import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/features/details/presentation/models/details_content.dart';
import 'package:movify/features/details/presentation/widgets/common/trailer_chrome_bar.dart';
import 'package:movify/features/details/presentation/widgets/common/trailer_video_surface.dart';

/// The visible trailer card: optional mini chrome bar above the video surface,
/// with the backdrop that matches expanded, mini or fullscreen presentation.
class TrailerPlayerFrame extends StatelessWidget {
  const TrailerPlayerFrame({
    super.key,
    required this.video,
    required this.isMini,
    required this.isFullscreen,
    required this.animDuration,
    required this.onExpand,
    required this.onClose,
    required this.onToggleFullscreen,
  });

  final VideoItem video;
  final bool isMini;
  final bool isFullscreen;
  final Duration animDuration;
  final VoidCallback onExpand;
  final VoidCallback onClose;
  final VoidCallback onToggleFullscreen;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    // Avoid clipping or elevation shadows around the native PlatformView
    // (WebView) so video frames don't re-mask every tick.
    return ClipRRect(
      borderRadius: isMini
          ? const BorderRadius.all(Radius.circular(Radii.md))
          : BorderRadius.zero,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: isFullscreen
              ? colors.surfacePrimary
              : isMini
              ? colors.surfaceBottomSheet
              : Colors.transparent,

          border: isMini
              ? Border.all(color: colors.surfaceDivider.withValues(alpha: 0.6))
              : null,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedSize(
              duration: animDuration,
              curve: Motion.standard,
              child: isMini
                  ? TrailerChromeBar(
                      title: video.name,
                      onExpand: onExpand,
                      onClose: onClose,
                    )
                  : const SizedBox.shrink(),
            ),
            Expanded(
              child: TrailerVideoSurface(
                key: ValueKey(video.youtubeKey),
                youtubeKey: video.youtubeKey,
                isFullscreen: isFullscreen,
                isMini: isMini,
                onToggleFullscreen: onToggleFullscreen,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
