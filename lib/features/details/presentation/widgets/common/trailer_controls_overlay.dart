import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/l10n/app_localizations.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

/// Custom player controls overlay wired to [TrailerPlayerCubit] fullscreen
/// instead of [YoutubePlayer]'s `Navigator.push` fullscreen route.
class TrailerControlsOverlay extends StatefulWidget {
  const TrailerControlsOverlay({
    super.key,
    required this.player,
    required this.controller,
    required this.isFullScreen,
    required this.onToggleFullScreen,
  });

  final Widget player;
  final YoutubePlayerController controller;
  final bool isFullScreen;
  final VoidCallback onToggleFullScreen;

  @override
  State<TrailerControlsOverlay> createState() => _TrailerControlsOverlayState();
}

class _TrailerControlsOverlayState extends State<TrailerControlsOverlay> {
  bool _visible = true;
  Timer? _hideTimer;
  StreamSubscription<YoutubePlayerValue>? _stateSub;
  PlayerState _lastState = PlayerState.unknown;

  @override
  void initState() {
    super.initState();
    _stateSub = widget.controller.listen(_onPlayerValue);
    _scheduleHide();
  }

  @override
  void dispose() {
    _hideTimer?.cancel();
    _stateSub?.cancel();
    super.dispose();
  }

  void _onPlayerValue(YoutubePlayerValue value) {
    if (value.playerState == _lastState) {
      return;
    }
    _lastState = value.playerState;
    if (value.playerState == PlayerState.playing) {
      _scheduleHide();
    } else if (value.playerState == PlayerState.paused ||
        value.playerState == PlayerState.ended) {
      _hideTimer?.cancel();
      if (mounted && !_visible) {
        setState(() => _visible = true);
      }
    }
  }

  void _scheduleHide() {
    _hideTimer?.cancel();
    _hideTimer = Timer(const Duration(seconds: 3), () {
      if (mounted && _lastState == PlayerState.playing) {
        setState(() => _visible = false);
      }
    });
  }

  void _toggleVisibility() {
    setState(() => _visible = !_visible);
    if (_visible) {
      _scheduleHide();
    } else {
      _hideTimer?.cancel();
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Stack(
      fit: StackFit.expand,
      children: [
        widget.player,
        // Sit above widget.player so our tap detector wins over
        // YoutubePlayer's internal _ControlsLayer GestureDetector.
        Positioned.fill(
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: _toggleVisibility,
          ),
        ),
        IgnorePointer(
          ignoring: !_visible,
          child: AnimatedOpacity(
            duration: Motion.resolve(context, Motion.short),
            opacity: _visible ? 1 : 0,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Center(
                  child: _CenterPlayControl(
                    controller: widget.controller,
                    onInteracted: _scheduleHide,
                  ),
                ),
                Align(
                  alignment: Alignment.bottomCenter,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          colors.surfacePrimary.withValues(alpha: 0.78),
                        ],
                      ),
                    ),
                    child: SafeArea(
                      top: false,
                      left: widget.isFullScreen,
                      right: widget.isFullScreen,
                      bottom: widget.isFullScreen,
                      child: _BottomControlsBar(
                        controller: widget.controller,
                        isFullScreen: widget.isFullScreen,
                        onToggleFullScreen: widget.onToggleFullScreen,
                        onInteracted: _scheduleHide,
                        onDragStart: () => _hideTimer?.cancel(),
                      ),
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

class _CenterPlayControl extends StatelessWidget {
  const _CenterPlayControl({
    required this.controller,
    required this.onInteracted,
  });

  final YoutubePlayerController controller;
  final VoidCallback onInteracted;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return YoutubeValueBuilder(
      controller: controller,
      buildWhen: (prev, curr) => prev.playerState != curr.playerState,
      builder: (context, value) {
        if (value.playerState == PlayerState.buffering) {
          return CircularProgressIndicator(color: colors.textPrimary);
        }
        final isPlaying = value.playerState == PlayerState.playing;
        return PressFeedback(
          onTap: () {
            isPlaying ? controller.pauseVideo() : controller.playVideo();
            onInteracted();
          },
          pressedOpacity: 0.7,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: colors.surfacePrimary.withValues(alpha: 0.55),
              shape: BoxShape.circle,
            ),
            child: Padding(
              padding: const EdgeInsets.all(Space.sm),
              child: Icon(
                isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
                color: colors.iconPrimary,
                size: 32,
              ),
            ),
          ),
        );
      },
    );
  }
}

class _BottomControlsBar extends StatefulWidget {
  const _BottomControlsBar({
    required this.controller,
    required this.isFullScreen,
    required this.onToggleFullScreen,
    required this.onInteracted,
    required this.onDragStart,
  });

  final YoutubePlayerController controller;
  final bool isFullScreen;
  final VoidCallback onToggleFullScreen;
  final VoidCallback onInteracted;
  final VoidCallback onDragStart;

  @override
  State<_BottomControlsBar> createState() => _BottomControlsBarState();
}

class _BottomControlsBarState extends State<_BottomControlsBar> {
  StreamSubscription<YoutubeVideoState>? _videoSub;
  double _position = 0;
  double? _draggingValue;

  double get _duration =>
      widget.controller.metadata.duration.inSeconds.toDouble();

  @override
  void initState() {
    super.initState();
    _position = widget.controller.currentTime;
    _videoSub = widget.controller.videoStateStream.listen((state) {
      if (mounted && _draggingValue == null) {
        setState(() => _position = state.position.inSeconds.toDouble());
      }
    });
  }

  @override
  void dispose() {
    _videoSub?.cancel();
    super.dispose();
  }

  String _format(double totalSeconds) {
    final s = totalSeconds.round().clamp(0, 86400);
    final m = s ~/ 60;
    final rem = s % 60;
    return '$m:${rem.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textTheme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context);
    final fullScreenLabel = widget.isFullScreen
        ? (l10n?.exitFullScreen ?? 'Exit fullscreen')
        : (l10n?.enterFullScreen ?? 'Enter fullscreen');

    final maxSeconds = _duration > 0 ? _duration : 1.0;
    final current = (_draggingValue ?? _position).clamp(0.0, maxSeconds);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: Space.sm),
      child: Row(
        children: [
          Text(
            '${_format(current)} / ${_format(_duration)}',
            style: textTheme.labelSmall?.copyWith(color: colors.textPrimary),
          ),
          Expanded(
            child: SliderTheme(
              data: SliderTheme.of(context).copyWith(
                trackHeight: 2,
                thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 6),
                overlayShape: const RoundSliderOverlayShape(overlayRadius: 12),
                activeTrackColor: colors.iconSecondary,
                inactiveTrackColor: colors.textPrimary.withValues(alpha: 0.3),
                thumbColor: colors.iconSecondary,
              ),
              child: Slider(
                value: current,
                max: maxSeconds,
                onChangeStart: (_) {
                  widget.onDragStart();
                  setState(() => _draggingValue = current);
                },
                onChanged: (v) => setState(() => _draggingValue = v),
                onChangeEnd: (v) {
                  widget.controller.seekTo(seconds: v, allowSeekAhead: true);
                  setState(() {
                    _position = v;
                    _draggingValue = null;
                  });
                  widget.onInteracted();
                },
              ),
            ),
          ),
          Semantics(
            button: true,
            label: fullScreenLabel,
            child: PressFeedback(
              onTap: () {
                widget.onToggleFullScreen();
                widget.onInteracted();
              },
              pressedOpacity: 0.6,
              child: Padding(
                padding: const EdgeInsets.all(Space.xsm),
                child: Icon(
                  widget.isFullScreen
                      ? Icons.fullscreen_exit_rounded
                      : Icons.fullscreen_rounded,
                  color: colors.iconPrimary,
                  size: 22,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
