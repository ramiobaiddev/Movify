import 'package:flutter/material.dart';
import 'package:movify/core/design_system/components/poster_card/poster_image.dart';
import 'package:movify/core/design_system/components/press_scale.dart';
import 'package:movify/core/design_system/components/poster_card/poster_metadata.dart';
import 'package:movify/core/design_system/components/poster_card/poster_rating_badge.dart';
import 'package:movify/core/design_system/tokens/radii.dart';
import 'package:movify/core/design_system/tokens/spacing.dart';

/// Production-ready Poster Card component mirroring Figma node `10:1258`.
///
/// Features:
/// - Pure widget composition (no private helper builder methods)
/// - Sub-widgets separated into their own dedicated files
/// - 2:3 poster aspect ratio (TMDB posters)
/// - Top-left rating chip with frosted background
/// - Top-right slot for any action button (e.g. `FavoriteButton`)
/// - Title & media type subtitle with single-line ellipsis
/// - Press feedback scale animation
class PosterCard extends StatelessWidget {
  const PosterCard({
    super.key,
    required this.imageUrl,
    required this.title,
    this.subtitle,
    this.rating,
    this.actionButton,
    this.onTap,
    this.onLongPress,
    this.width,
    this.borderRadius = Radii.lg,
    this.aspectRatio = 2 / 3,
    this.enableHero = false,
    this.heroTag,
  }) : assert(!enableHero || heroTag != null, 'enableHero needs a heroTag');

  final String imageUrl;
  final String title;
  final String? subtitle;
  final double? rating;

  /// Top-right overlay widget (e.g. `FavoriteButton`).
  final Widget? actionButton;

  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final double? width;
  final double borderRadius;
  final double aspectRatio;
  final bool enableHero;
  final Object? heroTag;

  @override
  Widget build(BuildContext context) {
    Widget card = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        AspectRatio(
          aspectRatio: aspectRatio,
          child: Stack(
            fit: StackFit.expand,
            children: [
              PosterImage(
                imageUrl: imageUrl,
                borderRadius: borderRadius,
                enableHero: enableHero,
                heroTag: heroTag,
              ),
              if (rating != null && rating! > 0)
                Positioned(
                  top: Space.sm,
                  left: Space.sm,
                  child: PosterRatingBadge(rating: rating!),
                ),
              if (actionButton != null)
                Positioned(
                  top: Space.sm,
                  right: Space.sm,
                  child: actionButton!,
                ),
            ],
          ),
        ),
        const SizedBox(height: Space.sm),
        Flexible(
          child: PosterMetadata(title: title, subtitle: subtitle),
        ),
      ],
    );

    if (width != null) {
      card = SizedBox(width: width, child: card);
    }

    return Semantics(
      button: onTap != null,
      onTap: onTap,
      child: PressScale(
        onTap: onTap,
        onLongPress: onLongPress,
        child: card,
      ),
    );
  }
}
