import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

/// Owns the [YoutubePlayerController] for a single [youtubeKey] and pauses
/// playback if the app moves to the background (YouTube embed ToS).
class TrailerVideoSurface extends StatefulWidget {
  const TrailerVideoSurface({super.key, required this.youtubeKey});

  final String youtubeKey;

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
    aspectRatio: 16 / 9,
    child: _showPlayer
        ? YoutubePlayer(
            controller: _controller,
            // TrailerOverlay sits outside GoRouter's Navigator and handles
            // landscape sizing itself; autoFullScreen would call Navigator.of
            // with no Navigator ancestor.
            autoFullScreen: false,
            enableFullScreenOnVerticalDrag: false,
          )
        : ColoredBox(color: context.colors.surfaceGenre),
  );
}
