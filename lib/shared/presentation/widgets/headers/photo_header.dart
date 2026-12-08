import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/shared/presentation/widgets/headers/header_button_row.dart';
import 'package:movify/shared/presentation/widgets/headers/parallax_backdrop.dart';
import 'package:movify/shared/presentation/widgets/headers/photo_header_backdrop.dart';
import 'package:movify/shared/presentation/widgets/headers/photo_header_portrait.dart';

/// Top of the actor and details screens (Figma "Actor View" / "movie details"):
/// a full-width photo that fades into the screen colour, a portrait that
/// overlaps the fade, and a row of round buttons on top.
///
/// The portrait can be a [Hero] so a poster flies into it.
class PhotoHeader extends StatelessWidget {
  const PhotoHeader({
    super.key,
    required this.backdropUrl,
    required this.portraitUrl,
    required this.onBack,
    this.actions = const [],
    this.portraitOverlay,
    this.portraitFallback,
    this.isPortraitBackdrop = false,
    this.portraitHeroTag,
  });

  static const double backdropHeight = 420;
  static const double fadeHeight = 90;
  static const double portraitTop = 251;
  static const double portraitWidth = 148;
  static const double portraitHeight = 223;
  static const double height = portraitTop + portraitHeight;

  /// Full-width picture behind everything. Null leaves the plain background.
  final String? backdropUrl;

  /// Picture in the portrait frame. Null shows [portraitFallback].
  final String? portraitUrl;

  final VoidCallback onBack;

  /// Buttons on the right, usually [HeaderCircleAction]s.
  final List<Widget> actions;

  /// Drawn over the bottom-right corner of the portrait (e.g. a play icon).
  final Widget? portraitOverlay;

  /// Shown in the portrait frame when there is no picture.
  final Widget? portraitFallback;

  /// True when [backdropUrl] is a portrait image (e.g. an actor photo or a
  /// poster fallback). On wide screens this centers the backdrop with side
  /// fades so the portrait is not awkwardly head-cropped.
  final bool isPortraitBackdrop;

  /// Makes the portrait a [Hero] with this tag. Null leaves it still.
  final Object? portraitHeroTag;

  @override
  Widget build(BuildContext context) => SizedBox(
    height: height,
    child: Stack(
      alignment: Alignment.topCenter,
      children: [
        Positioned.fill(
          child: ParallaxBackdrop(
            height: height,
            child: PhotoHeaderBackdrop(
              imageUrl: backdropUrl,
              isPortraitBackdrop: isPortraitBackdrop,
              backdropHeight: backdropHeight,
              fadeHeight: fadeHeight,
              totalHeight: height,
            ),
          ),
        ),
        Positioned(
          top: portraitTop,
          child: PhotoHeaderPortrait(
            imageUrl: portraitUrl,
            width: portraitWidth,
            height: portraitHeight,
            fallback: portraitFallback,
            overlay: portraitOverlay,
            heroTag: portraitHeroTag,
          ),
        ),
        Positioned(
          top: MediaQuery.paddingOf(context).top + Space.sm,
          left: Space.lg,
          right: Space.lg,
          child: HeaderButtonRow(onBack: onBack, actions: actions),
        ),
      ],
    ),
  );
}
