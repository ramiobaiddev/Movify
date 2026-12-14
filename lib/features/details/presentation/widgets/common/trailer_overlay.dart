import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/features/details/presentation/cubits/trailer_player_cubit/trailer_player_cubit.dart';
import 'package:movify/features/details/presentation/cubits/trailer_player_cubit/trailer_player_state.dart';
import 'package:movify/features/details/presentation/widgets/common/trailer_chrome_bar.dart';
import 'package:movify/features/details/presentation/widgets/common/trailer_expanded_scrim.dart';
import 'package:movify/features/details/presentation/widgets/common/trailer_overlay_geometry.dart';
import 'package:movify/features/details/presentation/widgets/common/trailer_video_surface.dart';

/// App-wide single-mount trailer overlay that morphs smoothly between an
/// expanded modal player and a draggable, corner-docked mini-player.
class TrailerOverlay extends StatefulWidget {
  const TrailerOverlay({super.key});

  @override
  State<TrailerOverlay> createState() => _TrailerOverlayState();
}

class _TrailerOverlayState extends State<TrailerOverlay>
    with WidgetsBindingObserver {
  Offset? _dragOffset;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Future<bool> didPopRoute() async {
    final cubit = context.read<TrailerPlayerCubit>();
    final state = cubit.state;
    if (state.isVisible && !state.isMini) {
      cubit.minimize();
      return true;
    }
    return false;
  }

  void _onPanEnd(
    DragEndDetails details,
    Size size,
    double miniWidth,
    double miniHeight,
    TrailerPlayerCubit cubit,
  ) {
    final offset = _dragOffset;
    if (offset == null) {
      return;
    }

    final center = offset + Offset(miniWidth / 2, miniHeight / 2);
    final flungOff =
        details.velocity.pixelsPerSecond.dx.abs() >
        TrailerOverlayGeometry.dismissVelocity;
    final pastEdge =
        center.dx < TrailerOverlayGeometry.edgeDismissMargin ||
        center.dx > size.width - TrailerOverlayGeometry.edgeDismissMargin;

    setState(() => _dragOffset = null);
    if (flungOff || pastEdge) {
      HapticFeedback.lightImpact();
      cubit.dismiss();
      return;
    }

    HapticFeedback.selectionClick();
    cubit.dockTo(TrailerOverlayGeometry.nearestCorner(center, size));
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final animDuration = Motion.resolve(context, Motion.medium);

    return BlocBuilder<TrailerPlayerCubit, TrailerPlayerState>(
      builder: (context, state) {
        final video = state.video;
        if (video == null) {
          _dragOffset = null;
          return const SizedBox.shrink();
        }

        final cubit = context.read<TrailerPlayerCubit>();
        final size = MediaQuery.sizeOf(context);
        final padding = MediaQuery.paddingOf(context);

        final expandedWidth = TrailerOverlayGeometry.expandedWidthFor(
          size,
          padding,
        );
        final expandedHeight = expandedWidth * 9 / 16;
        final miniWidth = TrailerOverlayGeometry.miniWidthFor(size.width);
        final miniHeight = TrailerOverlayGeometry.miniHeightFor(miniWidth);

        final dock = TrailerOverlayGeometry.cornerOffset(
          corner: state.corner,
          size: size,
          padding: padding,
          miniWidth: miniWidth,
          miniHeight: miniHeight,
        );
        final expandedTop =
            padding.top + (size.height - padding.vertical - expandedHeight) / 2;
        final pos = state.isMini
            ? (_dragOffset ?? dock)
            : Offset((size.width - expandedWidth) / 2, expandedTop);

        return Stack(
          fit: StackFit.expand,
          children: [
            AnimatedSwitcher(
              duration: animDuration,
              switchInCurve: Motion.enter,
              switchOutCurve: Motion.exit,
              child: state.isMini
                  ? const SizedBox.shrink(key: ValueKey('no_scrim'))
                  : TrailerExpandedScrim(
                      key: const ValueKey('scrim'),
                      title: video.name,
                      titleTop:
                          expandedTop -
                          padding.top +
                          expandedHeight +
                          Space.lg,
                      onMinimize: cubit.minimize,
                      onClose: cubit.dismiss,
                    ),
            ),
            AnimatedPositioned(
              duration: _dragOffset != null ? Duration.zero : animDuration,
              curve: Motion.standard,
              left: pos.dx,
              top: pos.dy,
              width: state.isMini ? miniWidth : expandedWidth,
              height: state.isMini ? miniHeight : expandedHeight,
              child: GestureDetector(
                onPanStart: state.isMini
                    ? (_) => setState(() => _dragOffset = dock)
                    : null,
                onPanUpdate: state.isMini
                    ? (d) => setState(
                        () => _dragOffset = (_dragOffset ?? dock) + d.delta,
                      )
                    : null,
                onPanEnd: state.isMini
                    ? (d) => _onPanEnd(d, size, miniWidth, miniHeight, cubit)
                    : null,
                // Avoid clipping or elevation shadows around the native
                // PlatformView (WebView) so video frames don't re-mask every tick.
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: state.isMini
                        ? colors.surfaceBottomSheet
                        : Colors.transparent,
                    borderRadius: state.isMini
                        ? const BorderRadius.vertical(
                            top: Radius.circular(Radii.md),
                          )
                        : BorderRadius.zero,
                    border: state.isMini
                        ? Border.all(
                            color: colors.surfaceDivider.withValues(
                              alpha: 0.6,
                            ),
                          )
                        : null,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      AnimatedSize(
                        duration: animDuration,
                        curve: Motion.standard,
                        child: state.isMini
                            ? TrailerChromeBar(
                                title: video.name,
                                onExpand: cubit.expand,
                                onClose: cubit.dismiss,
                              )
                            : const SizedBox.shrink(),
                      ),
                      Expanded(
                        child: TrailerVideoSurface(
                          key: ValueKey(video.youtubeKey),
                          youtubeKey: video.youtubeKey,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
