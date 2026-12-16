import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/features/details/presentation/widgets/common/trailer_bottom_bar.dart';
import 'package:movify/features/details/presentation/widgets/common/trailer_error_overlay.dart';
import 'package:movify/l10n/app_localizations.dart';
import 'package:movify/shared/presentation/widgets/headers/header_circle.dart';
import 'package:movify/shared/presentation/widgets/headers/header_circle_action.dart';
import 'package:youtube_player/youtube_player.dart';

/// Custom controls drawn over the YouTube embed via [YoutubePlayer.controlsBuilder]:
/// tap to reveal, play/pause or buffering indicator, vertical swipe to toggle
/// fullscreen, error fallback, and (outside mini-player) a seek bar.
class TrailerControls extends StatefulWidget {
  const TrailerControls({
    super.key,
    required this.controller,
    required this.value,
    required this.youtubeKey,
    required this.isFullscreen,
    required this.isMini,
    required this.onToggleFullscreen,
  });

  final YoutubePlayerController controller;
  final YoutubePlayerValue value;
  final String youtubeKey;
  final bool isFullscreen;
  final bool isMini;
  final VoidCallback onToggleFullscreen;

  @override
  State<TrailerControls> createState() => _TrailerControlsState();
}

class _TrailerControlsState extends State<TrailerControls> {
  static const Duration _autoHide = Duration(seconds: 3);
  static const double _swipeVelocityThreshold = 300;

  Timer? _hideTimer;
  bool _visible = true;

  @override
  void initState() {
    super.initState();
    _scheduleHide();
  }

  @override
  void dispose() {
    _hideTimer?.cancel();
    super.dispose();
  }

  void _scheduleHide() {
    _hideTimer?.cancel();
    _hideTimer = Timer(_autoHide, () {
      if (mounted) {
        setState(() => _visible = false);
      }
    });
  }

  void _show() {
    setState(() => _visible = true);
    _scheduleHide();
  }

  void _hide() {
    _hideTimer?.cancel();
    setState(() => _visible = false);
  }

  void _togglePlayback({required bool isPlaying}) {
    if (isPlaying) {
      widget.controller.pauseVideo();
    } else {
      widget.controller.playVideo();
    }
    _scheduleHide();
  }

  void _retry() {
    widget.controller.loadVideoById(videoId: widget.youtubeKey);
    _show();
  }

  void _onVerticalDragEnd(DragEndDetails details) {
    final velocity = details.primaryVelocity ?? 0;
    if (!widget.isFullscreen && velocity < -_swipeVelocityThreshold) {
      widget.onToggleFullscreen();
    } else if (widget.isFullscreen && velocity > _swipeVelocityThreshold) {
      widget.onToggleFullscreen();
    }
  }

  @override
  Widget build(BuildContext context) {
    final value = widget.value;
    if (value.hasError || value.loadError != null) {
      return TrailerErrorOverlay(
        youtubeKey: widget.youtubeKey,
        isMini: widget.isMini,
        onRetry: _retry,
      );
    }

    final l10n = AppLocalizations.of(context);
    final animDuration = Motion.resolve(context, Motion.short);
    final insets = widget.isFullscreen;
    final isPlaying = value.playerState == PlayerState.playing;
    final isLoading =
        !value.isReady || value.playerState == PlayerState.buffering;
    final showControls = _visible || (!isPlaying && !isLoading);
    final durationSeconds = value.metaData.duration.inMilliseconds / 1000;

    return Stack(
      fit: StackFit.expand,
      children: [
        Positioned.fill(
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: showControls && isPlaying ? _hide : _show,
            onVerticalDragEnd: widget.isMini ? null : _onVerticalDragEnd,
          ),
        ),
        AnimatedOpacity(
          opacity: showControls || isLoading ? 1 : 0,
          duration: animDuration,
          child: IgnorePointer(
            ignoring: !showControls && !isLoading,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Center(
                  child: isLoading
                      ? HeaderCircle(
                          child: SizedBox.square(
                            dimension: 18,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: context.colors.textOnImage,
                            ),
                          ),
                        )
                      : HeaderCircleAction(
                          icon: isPlaying
                              ? Icons.pause_rounded
                              : Icons.play_arrow_rounded,
                          label: isPlaying
                              ? l10n?.pauseTrailer ?? 'Pause trailer'
                              : l10n?.playTrailer ?? 'Play trailer',
                          onTap: () => _togglePlayback(isPlaying: isPlaying),
                        ),
                ),
                if (!widget.isMini)
                  Positioned(
                    left: 0,
                    right: 0,
                    bottom: 0,
                    child: SafeArea(
                      top: false,
                      bottom: insets,
                      left: insets,
                      right: insets,
                      minimum: const EdgeInsets.all(Space.sm),
                      child: TrailerBottomBar(
                        controller: widget.controller,
                        durationSeconds: durationSeconds,
                        isFullscreen: widget.isFullscreen,
                        onToggleFullscreen: widget.onToggleFullscreen,
                        onInteraction: _scheduleHide,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
