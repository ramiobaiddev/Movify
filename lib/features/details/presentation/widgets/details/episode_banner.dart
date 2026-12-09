import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/core/network/api/services/tmdb/tmdb_image_size.dart';
import 'package:movify/core/utils/extensions/nullable_string_extension.dart';

/// Wide 16:8.5 episode still with a bottom fade into [fadeColor], a frosted
/// [label] pill in the top-left corner, and an optional [trailing] pill in the
/// top-right corner.
class EpisodeBanner extends StatelessWidget {
  const EpisodeBanner({
    super.key,
    required this.label,
    required this.fadeColor,
    this.imagePath,
    this.fallbackPath,
    this.trailing,
  });

  final String label;
  final Color fadeColor;
  final String? imagePath;
  final String? fallbackPath;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final text = Theme.of(context).textTheme;
    final effectivePath =
        imagePath.nonEmptyOrNull ?? fallbackPath.nonEmptyOrNull;
    final placeholder = Center(
      child: Icon(Icons.movie_outlined, size: 32, color: colors.iconSecondary),
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        final height = (constraints.maxWidth * 8.5 / 16).clamp(170.0, 500.0);

        return SizedBox(
          height: height,
          child: Stack(
            fit: StackFit.expand,
            children: [
              ColoredBox(
                color: colors.surfacePlaceholderImage,
                child: effectivePath == null
                    ? placeholder
                    : CachedNetworkImage(
                        imageUrl: tmdbImageSize(
                          TmdbImageSize.w780,
                          effectivePath,
                        ),
                        fit: BoxFit.cover,
                        alignment: Alignment.topCenter,
                        memCacheWidth: constraints.maxWidth.isFinite
                            ? (constraints.maxWidth *
                                      MediaQuery.devicePixelRatioOf(context))
                                  .round()
                            : null,
                        fadeInDuration: Motion.short,
                        errorWidget: (_, _, _) => placeholder,
                      ),
              ),
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                height: 48,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [fadeColor.withValues(alpha: 0), fadeColor],
                    ),
                  ),
                ),
              ),
              Positioned(
                top: Space.md,
                left: Space.md,
                right: Space.md,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _BannerPill(
                      child: Text(
                        label,
                        style: text.labelSmall?.copyWith(
                          color: colors.textOnImage,
                        ),
                      ),
                    ),
                    if (trailing != null) _BannerPill(child: trailing!),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _BannerPill extends StatelessWidget {
  const _BannerPill({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      color: context.colors.surfaceBlurBackground.withValues(alpha: 0.75),
      borderRadius: BorderRadius.circular(Radii.full),
    ),
    child: Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: Space.md,
        vertical: Space.xsm,
      ),
      child: child,
    ),
  );
}
