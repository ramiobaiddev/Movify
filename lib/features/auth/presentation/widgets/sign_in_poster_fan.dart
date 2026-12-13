import 'dart:math' as math;

import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/constants/welcome_assets.dart';
import 'package:movify/core/design_system/design_system.dart';

/// Five posters fanned out across the top of Sign in (Figma "Poster stack"):
/// the middle one first, then the sides, each floating a little out of step.
/// Fades into the background at the bottom.
class SignInPosterFan extends StatelessWidget {
  const SignInPosterFan({super.key});

  static const _designWidth = 390.0;
  static const _designHeight = 230.0;

  /// Expected height for a given available [width], matching the fan's aspect
  /// ratio so surrounding slivers do not clip its bottom fade.
  static double heightForWidth(double width) =>
      _designHeight * (width / _designWidth);

  /// Back to front; `order` is when it enters.
  static const _slots = [
    _Slot(96, 144, -14, 48, 14, 0.55, 2),
    _Slot(96, 144, 308, 48, -14, 0.55, 2),
    _Slot(112, 168, 36, 22, 8, 0.8, 1),
    _Slot(112, 168, 242, 22, -8, 0.8, 1),
    _Slot(128, 192, 131, 8, 0, 1, 0),
  ];

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final scale = constraints.maxWidth / _designWidth;

      return SizedBox(
        height: heightForWidth(constraints.maxWidth),
        width: constraints.maxWidth,
        child: Stack(
          children: [
            for (final (i, slot) in _slots.indexed)
              Positioned(
                left: slot.x * scale,
                top: slot.y * scale,
                width: slot.width * scale,
                height: slot.height * scale,
                child: Entrance(
                  index: slot.order,
                  child: Drift(
                    phase: i / _slots.length,
                    child: Opacity(
                      opacity: slot.opacity,
                      child: Transform.rotate(
                        angle: -slot.degrees * math.pi / 180,
                        child: _Poster(url: WelcomeAssets.column1Posters[i]),
                      ),
                    ),
                  ),
                ),
              ),
            const Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              height: 110,
              child: _Fade(),
            ),
          ],
        ),
      );
    },
  );
}

class _Slot {
  const _Slot(
    this.width,
    this.height,
    this.x,
    this.y,
    this.degrees,
    this.opacity,
    this.order,
  );

  final double width;
  final double height;
  final double x;
  final double y;
  final double degrees;
  final double opacity;
  final int order;
}

class _Poster extends StatelessWidget {
  const _Poster({required this.url});

  final String url;

  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: BorderRadius.circular(Radii.sm),
    child: ColoredBox(
      color: context.colors.surfacePlaceholderImage,
      child: LayoutBuilder(
        builder: (context, constraints) => CachedNetworkImage(
          imageUrl: url,
          fit: BoxFit.cover,
          memCacheWidth: constraints.maxWidth.isFinite
              ? (constraints.maxWidth * MediaQuery.devicePixelRatioOf(context))
                    .round()
              : null,
          errorWidget: (_, _, _) => const SizedBox.shrink(),
        ),
      ),
    ),
  );
}

class _Fade extends StatelessWidget {
  const _Fade();

  @override
  Widget build(BuildContext context) {
    final background = context.colors.surfacePrimary;

    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [background.withValues(alpha: 0), background],
        ),
      ),
    );
  }
}
