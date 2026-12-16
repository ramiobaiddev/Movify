import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/features/details/presentation/widgets/common/trailer_progress_bar.dart';
import 'package:movify/l10n/app_localizations.dart';
import 'package:youtube_player/youtube_player.dart';

/// Bottom control strip: seek bar with times plus the fullscreen toggle.
class TrailerBottomBar extends StatelessWidget {
  const TrailerBottomBar({
    super.key,
    required this.controller,
    required this.durationSeconds,
    required this.isFullscreen,
    required this.onToggleFullscreen,
    required this.onInteraction,
  });

  final YoutubePlayerController controller;
  final double durationSeconds;
  final bool isFullscreen;
  final VoidCallback onToggleFullscreen;
  final VoidCallback onInteraction;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final l10n = AppLocalizations.of(context);
    final label = isFullscreen
        ? l10n?.exitFullscreen ?? 'Exit full screen'
        : l10n?.enterFullscreen ?? 'Enter full screen';

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.surfaceBlurBackground,
        borderRadius: BorderRadius.circular(Radii.md),
      ),
      // The overlay lives above the router, outside any Scaffold, so nothing
      // provides the Material ancestor that Slider requires.
      child: Material(
        type: MaterialType.transparency,
        child: Padding(
          padding: const EdgeInsetsDirectional.only(start: Space.sm),
          child: Row(
            children: [
              Expanded(
                child: TrailerProgressBar(
                  controller: controller,
                  durationSeconds: durationSeconds,
                  onInteraction: onInteraction,
                ),
              ),
              Semantics(
                button: true,
                label: label,
                child: PressFeedback(
                  onTap: onToggleFullscreen,
                  pressedOpacity: 0.6,
                  child: Padding(
                    padding: const EdgeInsets.all(Space.sm),
                    child: Icon(
                      isFullscreen
                          ? Icons.fullscreen_exit_rounded
                          : Icons.fullscreen_rounded,
                      size: 24,
                      color: colors.textOnImage,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
