import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/features/details/presentation/cubits/trailer_player_cubit/trailer_player_cubit.dart';
import 'package:movify/features/details/presentation/cubits/trailer_player_cubit/trailer_player_state.dart';
import 'package:movify/features/details/presentation/widgets/common/trailer_chrome_bar.dart';
import 'package:movify/features/details/presentation/widgets/common/trailer_video_surface.dart';
import 'package:movify/l10n/app_localizations.dart';
import 'package:movify/shared/presentation/widgets/headers/header_circle_action.dart';

/// App-wide single-mount trailer overlay that morphs smoothly between an
/// expanded modal player and a draggable, corner-docked mini-player.
class TrailerOverlay extends StatefulWidget {
  const TrailerOverlay({super.key});

  static const double _miniWidth = 220;
  static const double _miniChromeHeight = 32;
  static const double _bottomBarClearance = 96;
  static const double _dismissVelocity = 700;

  @override
  State<TrailerOverlay> createState() => _TrailerOverlayState();
}

class _TrailerOverlayState extends State<TrailerOverlay> {
  Offset? _dragOffset;

  Offset _cornerOffset(
    MiniCorner corner,
    Size size,
    EdgeInsets padding,
    double miniH,
  ) {
    final left = corner == MiniCorner.topLeft || corner == MiniCorner.bottomLeft
        ? padding.left + Space.md
        : size.width - padding.right - Space.md - TrailerOverlay._miniWidth;
    final top = corner == MiniCorner.topLeft || corner == MiniCorner.topRight
        ? padding.top + Space.md
        : size.height -
              padding.bottom -
              TrailerOverlay._bottomBarClearance -
              miniH;
    return Offset(left, top);
  }

  MiniCorner _nearestCorner(Offset center, Size size) {
    final isLeft = center.dx < size.width / 2;
    final isTop = center.dy < size.height / 2;
    return switch ((isTop, isLeft)) {
      (true, true) => MiniCorner.topLeft,
      (true, false) => MiniCorner.topRight,
      (false, true) => MiniCorner.bottomLeft,
      (false, false) => MiniCorner.bottomRight,
    };
  }

  void _onPanEnd(
    DragEndDetails details,
    Size size,
    double miniH,
    TrailerPlayerCubit cubit,
  ) {
    final offset = _dragOffset;
    if (offset == null) {
      return;
    }

    final center = offset + Offset(TrailerOverlay._miniWidth / 2, miniH / 2);
    final vx = details.velocity.pixelsPerSecond.dx;
    final flungOff = vx.abs() > TrailerOverlay._dismissVelocity;
    final pastEdge = center.dx < 24 || center.dx > size.width - 24;

    setState(() => _dragOffset = null);
    if (flungOff || pastEdge) {
      HapticFeedback.lightImpact();
      cubit.dismiss();
      return;
    }

    HapticFeedback.selectionClick();
    cubit.dockTo(_nearestCorner(center, size));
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

        final expandedWidth = math.min(size.width, 640.0);
        final expandedHeight = expandedWidth * 9 / 16;
        const miniHeight =
            TrailerOverlay._miniChromeHeight +
            TrailerOverlay._miniWidth * 9 / 16;

        final dock = _cornerOffset(state.corner, size, padding, miniHeight);
        final expandedTop = (size.height - expandedHeight) / 2;
        final pos = state.isMini
            ? (_dragOffset ?? dock)
            : Offset((size.width - expandedWidth) / 2, expandedTop);
        final closeLabel = AppLocalizations.of(context)?.close ?? 'Close';

        return PopScope(
          canPop: state.isMini,
          onPopInvokedWithResult: (didPop, _) {
            if (!didPop && !state.isMini) {
              cubit.minimize();
            }
          },
          child: Stack(
            fit: StackFit.expand,
            children: [
              AnimatedSwitcher(
                duration: animDuration,
                switchInCurve: Motion.enter,
                switchOutCurve: Motion.exit,
                child: state.isMini
                    ? const SizedBox.shrink(key: ValueKey('no_scrim'))
                    : GestureDetector(
                        key: const ValueKey('scrim'),
                        onTap: cubit.minimize,
                        child: ColoredBox(
                          color: colors.surfacePrimary.withValues(alpha: 0.92),
                          child: SafeArea(
                            child: Stack(
                              children: [
                                Positioned(
                                  top: Space.sm,
                                  left: Space.lg,
                                  child: HeaderCircleAction(
                                    icon: Icons.close_rounded,
                                    label: closeLabel,
                                    onTap: cubit.dismiss,
                                  ),
                                ),
                                Positioned(
                                  top: Space.sm,
                                  right: Space.lg,
                                  child: HeaderCircleAction(
                                    icon: Icons.picture_in_picture_alt_rounded,
                                    label: 'PiP',
                                    onTap: cubit.minimize,
                                  ),
                                ),
                                Positioned(
                                  left: Space.lg,
                                  right: Space.lg,
                                  top:
                                      expandedTop -
                                      padding.top +
                                      expandedHeight +
                                      Space.lg,
                                  child: Text(
                                    video.name,
                                    style: Theme.of(context)
                                        .textTheme
                                        .labelLarge
                                        ?.copyWith(color: colors.textPrimary),
                                    textAlign: TextAlign.center,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
              ),
              AnimatedPositioned(
                duration: _dragOffset != null ? Duration.zero : animDuration,
                curve: Motion.standard,
                left: pos.dx,
                top: pos.dy,
                width: state.isMini ? TrailerOverlay._miniWidth : expandedWidth,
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
                      ? (d) => _onPanEnd(d, size, miniHeight, cubit)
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
                        Flexible(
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
          ),
        );
      },
    );
  }
}
