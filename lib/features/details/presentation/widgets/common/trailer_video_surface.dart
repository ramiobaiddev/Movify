import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/features/details/presentation/widgets/common/trailer_controls_overlay.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

/// Owns the [YoutubePlayerController] for a single [youtubeKey] and pauses
/// playback if the app moves to the background (YouTube embed ToS).
class TrailerVideoSurface extends StatefulWidget {
  const TrailerVideoSurface({
    super.key,
    required this.youtubeKey,
    required this.isMini,
    required this.isFullScreen,
    required this.aspectRatio,
    required this.onToggleFullScreen,
  });

  final String youtubeKey;
  final bool isMini;
  final bool isFullScreen;
  final double aspectRatio;
  final VoidCallback onToggleFullScreen;

  @override
  State<TrailerVideoSurface> createState() => _TrailerVideoSurfaceState();
}

class _TrailerVideoSurfaceState extends State<TrailerVideoSurface>
    with WidgetsBindingObserver {
  late final YoutubePlayerController _controller;
  bool _showPlayer = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _controller = YoutubePlayerController.fromVideoId(
      autoPlay: true,
      videoId: widget.youtubeKey,
    );
    Future<void>.delayed(Motion.short, () {
      if (mounted) {
        setState(() => _showPlayer = true);
      }
    });
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.inactive ||
        state == AppLifecycleState.paused) {
      _controller.pauseVideo();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _controller.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AspectRatio(
    aspectRatio: widget.aspectRatio,
    child: _showPlayer
        ? YoutubePlayer(
            controller: _controller,
            aspectRatio: widget.aspectRatio,
            // TrailerOverlay sits outside GoRouter's Navigator and manages
            // fullscreen itself; default fullscreen would call Navigator.of
            // with no Navigator ancestor.
            autoFullScreen: false,
            enableFullScreenOnVerticalDrag: false,
            builder: (context, player, controller) => widget.isMini
                ? player
                : TrailerControlsOverlay(
                    player: player,
                    controller: controller,
                    isFullScreen: widget.isFullScreen,
                    onToggleFullScreen: widget.onToggleFullScreen,
                  ),
          )
        : ColoredBox(color: context.colors.surfaceGenre),
  );
}
