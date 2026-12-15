import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/features/details/presentation/widgets/common/trailer_controls.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

/// Owns the [YoutubePlayerController] for a single [youtubeKey] and pauses
/// playback if the app moves to the background (YouTube embed ToS).
class TrailerVideoSurface extends StatefulWidget {
  const TrailerVideoSurface({
    super.key,
    required this.youtubeKey,
    required this.isFullscreen,
    required this.showFullscreenButton,
    required this.onToggleFullscreen,
  });

  final String youtubeKey;
  final bool isFullscreen;
  final bool showFullscreenButton;
  final VoidCallback onToggleFullscreen;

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

  // Center gives the 16:9 box loose constraints so fullscreen letterboxes
  // instead of stretching the video to the screen's aspect ratio.
  @override
  Widget build(BuildContext context) => Center(
    child: AspectRatio(
      aspectRatio: 16 / 9,
      child: _showPlayer
          ? YoutubePlayer(
              controller: _controller,
              // TrailerOverlay sits outside GoRouter's Navigator, so the
              // package's route-based fullscreen cannot be used. Fullscreen is
              // driven by TrailerPlayerCubit and the controls below replace
              // the package's default ones (and its fullscreen button).
              autoFullScreen: false,
              enableFullScreenOnVerticalDrag: false,
              builder: (context, player, _) => TrailerControls(
                controller: _controller,
                player: player,
                isFullscreen: widget.isFullscreen,
                showFullscreenButton: widget.showFullscreenButton,
                onToggleFullscreen: widget.onToggleFullscreen,
              ),
            )
          : ColoredBox(color: context.colors.surfaceGenre),
    ),
  );
}
