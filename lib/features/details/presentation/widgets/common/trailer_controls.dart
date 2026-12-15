import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/l10n/app_localizations.dart';
import 'package:movify/shared/presentation/widgets/headers/header_circle_action.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

/// Minimal custom controls drawn over the YouTube embed: tap to reveal, a
/// play/pause button and (when allowed) a fullscreen toggle. Replaces the
/// package's default controls, whose fullscreen button needs a Navigator
/// ancestor that the app-wide trailer overlay does not have.
class TrailerControls extends StatefulWidget {
  const TrailerControls({
    super.key,
    required this.controller,
    required this.player,
    required this.isFullscreen,
    required this.showFullscreenButton,
    required this.onToggleFullscreen,
  });

  final YoutubePlayerController controller;
  final Widget player;
  final bool isFullscreen;
  final bool showFullscreenButton;
  final VoidCallback onToggleFullscreen;

  @override
  State<TrailerControls> createState() => _TrailerControlsState();
}

class _TrailerControlsState extends State<TrailerControls> {
  static const Duration _autoHide = Duration(seconds: 3);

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

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final animDuration = Motion.resolve(context, Motion.short);

    return YoutubeValueBuilder(
      controller: widget.controller,
      builder: (context, value) {
        final isPlaying = value.playerState == PlayerState.playing;
        final showControls = _visible || !isPlaying;

        return Stack(
          fit: StackFit.expand,
          children: [
            widget.player,
            GestureDetector(
              behavior: HitTestBehavior.translucent,
              onTap: showControls && isPlaying ? _hide : _show,
            ),
            AnimatedOpacity(
              opacity: showControls ? 1 : 0,
              duration: animDuration,
              child: IgnorePointer(
                ignoring: !showControls,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Center(
                      child: HeaderCircleAction(
                        icon: isPlaying
                            ? Icons.pause_rounded
                            : Icons.play_arrow_rounded,
                        label: isPlaying
                            ? l10n?.pauseTrailer ?? 'Pause trailer'
                            : l10n?.playTrailer ?? 'Play trailer',
                        onTap: () => _togglePlayback(isPlaying: isPlaying),
                      ),
                    ),
                    if (widget.showFullscreenButton)
                      SafeArea(
                        top: widget.isFullscreen,
                        bottom: widget.isFullscreen,
                        left: widget.isFullscreen,
                        right: widget.isFullscreen,
                        minimum: const EdgeInsets.all(Space.sm),
                        child: Align(
                          alignment: AlignmentDirectional.bottomEnd,
                          child: HeaderCircleAction(
                            icon: widget.isFullscreen
                                ? Icons.fullscreen_exit_rounded
                                : Icons.fullscreen_rounded,
                            label: widget.isFullscreen
                                ? l10n?.exitFullscreen ?? 'Exit full screen'
                                : l10n?.enterFullscreen ?? 'Enter full screen',
                            onTap: widget.onToggleFullscreen,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
