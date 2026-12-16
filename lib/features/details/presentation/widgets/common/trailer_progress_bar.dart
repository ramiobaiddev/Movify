import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:youtube_player/youtube_player.dart';

/// Elapsed time, seek slider and total duration for the trailer controls.
class TrailerProgressBar extends StatefulWidget {
  const TrailerProgressBar({
    super.key,
    required this.controller,
    required this.durationSeconds,
    required this.onInteraction,
  });

  final YoutubePlayerController controller;

  /// Latest metadata duration in seconds (available even before ticks emit).
  final double durationSeconds;

  /// Called while the user scrubs so the controls stay visible.
  final VoidCallback onInteraction;

  @override
  State<TrailerProgressBar> createState() => _TrailerProgressBarState();
}

class _TrailerProgressBarState extends State<TrailerProgressBar> {
  double? _scrubSeconds;
  double? _pendingSeekSeconds;
  Duration? _lastTickPosition;

  @override
  void didUpdateWidget(TrailerProgressBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      _scrubSeconds = null;
      _pendingSeekSeconds = null;
      _lastTickPosition = null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final labelStyle = Theme.of(
      context,
    ).textTheme.labelSmall?.copyWith(color: colors.textOnImage);
    final sliderTheme = SliderTheme.of(context).copyWith(
      trackHeight: 3,
      activeTrackColor: colors.primaryDefault,
      inactiveTrackColor: colors.textOnImage.withValues(alpha: 0.3),
      thumbColor: colors.primaryDefault,
      thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 6),
      overlayShape: SliderComponentShape.noOverlay,
    );

    return StreamBuilder<YoutubeVideoState>(
      stream: widget.controller.videoStateStream,
      builder: (context, snapshot) {
        final tickPosition = snapshot.data?.position;
        if (tickPosition != null && tickPosition != _lastTickPosition) {
          _lastTickPosition = tickPosition;
          _pendingSeekSeconds = null;
        }

        final duration = math.max(
          widget.controller.duration,
          widget.durationSeconds,
        );
        final max = duration > 0 ? duration : 1.0;
        final liveSeconds =
            _pendingSeekSeconds ?? widget.controller.currentTime;
        final value = (_scrubSeconds ?? liveSeconds).clamp(0.0, max).toDouble();

        return Row(
          children: [
            Text(TrailerTimeFormat.format(value), style: labelStyle),
            Expanded(
              child: SliderTheme(
                data: sliderTheme,
                child: Slider(
                  value: value,
                  max: max,
                  onChangeStart: (_) => widget.onInteraction(),
                  onChanged: duration > 0
                      ? (seconds) {
                          setState(() => _scrubSeconds = seconds);
                          widget.controller.seekTo(seconds: seconds);
                          widget.onInteraction();
                        }
                      : null,
                  onChangeEnd: (seconds) {
                    widget.controller.seekTo(
                      seconds: seconds,
                      allowSeekAhead: true,
                    );
                    setState(() {
                      _pendingSeekSeconds = seconds;
                      _scrubSeconds = null;
                    });
                    widget.onInteraction();
                  },
                ),
              ),
            ),
            Text(TrailerTimeFormat.format(duration), style: labelStyle),
          ],
        );
      },
    );
  }
}

/// Formats seconds as `m:ss` for the trailer progress labels.
abstract final class TrailerTimeFormat {
  static String format(double seconds) {
    final total = seconds.isFinite && seconds > 0 ? seconds.floor() : 0;
    final secs = (total % 60).toString().padLeft(2, '0');
    return '${total ~/ 60}:$secs';
  }
}
