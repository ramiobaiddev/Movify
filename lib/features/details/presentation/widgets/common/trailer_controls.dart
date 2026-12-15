import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/features/details/presentation/widgets/common/trailer_bottom_bar.dart';
import 'package:movify/l10n/app_localizations.dart';
import 'package:movify/shared/presentation/widgets/headers/header_circle_action.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

/// Custom controls drawn over the YouTube embed: tap to reveal, a play/pause
/// button and (outside the mini-player) a seek bar with a fullscreen toggle.
/// Replaces the package's default controls, whose fullscreen button needs a
/// Navigator ancestor that the app-wide trailer overlay does not have.
class TrailerControls extends StatefulWidget {
  const TrailerControls({
    super.key,
    required this.controller,
    required this.player,
    required this.isFullscreen,
    required this.isMini,
    required this.onToggleFullscreen,
  });

  final YoutubePlayerController controller;
  final Widget player;
  final bool isFullscreen;
  final bool isMini;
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
    final insets = widget.isFullscreen;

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
                    if (!widget.isMini)
                      Align(
                        alignment: Alignment.bottomCenter,
                        child: SafeArea(
                          top: false,
                          bottom: insets,
                          left: insets,
                          right: insets,
                          minimum: const EdgeInsets.all(Space.sm),
                          child: TrailerBottomBar(
                            controller: widget.controller,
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
      },
    );
  }
}
