import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/core/utils/app_logger.dart';
import 'package:movify/features/details/presentation/widgets/common/trailer_controls.dart';
import 'package:youtube_player/youtube_player.dart';

/// Owns the [YoutubePlayerController] for a single [youtubeKey] and pauses
/// playback if the app moves to the background (YouTube embed ToS).
class TrailerVideoSurface extends StatefulWidget {
  const TrailerVideoSurface({
    super.key,
    required this.youtubeKey,
    required this.isFullscreen,
    required this.isMini,
    required this.onToggleFullscreen,
  });

  final String youtubeKey;
  final bool isFullscreen;
  final bool isMini;
  final VoidCallback onToggleFullscreen;

  @override
  State<TrailerVideoSurface> createState() => _TrailerVideoSurfaceState();
}

class _TrailerVideoSurfaceState extends State<TrailerVideoSurface>
    with WidgetsBindingObserver {
  YoutubePlayerController? _controller;
  bool _showPlayer = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    Future<void>.delayed(Motion.short, () {
      if (mounted) {
        setState(() => _showPlayer = true);
      }
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_controller != null) {
      return;
    }
    final languageCode = Localizations.maybeLocaleOf(context)?.languageCode ?? 'en';
    _controller = YoutubePlayerController.fromVideoId(
      autoPlay: true,
      videoId: widget.youtubeKey,
      params: YoutubePlayerParams(
        enableCaption: false,
        strictRelatedVideos: true,
        showVideoAnnotations: false,
        interfaceLanguage: languageCode,
        captionLanguage: languageCode,
      ),
      onLoadError: (error) {
        AppLogger.error('Trailer load error (${widget.youtubeKey}): $error');
      },
    );
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.inactive ||
        state == AppLifecycleState.paused) {
      _controller?.pauseVideo();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _controller?.close();
    super.dispose();
  }

  // Center gives the 16:9 box loose constraints so fullscreen letterboxes
  // instead of stretching the video to the screen's aspect ratio.
  @override
  Widget build(BuildContext context) {
    final controller = _controller;
    final background = context.colors.surfaceGenre;

    return Center(
      child: AspectRatio(
        aspectRatio: 16 / 9,
        child: _showPlayer && controller != null
            ? YoutubePlayer(
                controller: controller,
                backgroundColor: background,
                controlsBuilder: (context, value) => TrailerControls(
                  controller: controller,
                  value: value,
                  youtubeKey: widget.youtubeKey,
                  isFullscreen: widget.isFullscreen,
                  isMini: widget.isMini,
                  onToggleFullscreen: widget.onToggleFullscreen,
                ),
              )
            : ColoredBox(color: background),
      ),
    );
  }
}
