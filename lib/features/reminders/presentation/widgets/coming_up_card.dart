import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/core/network/api/services/tmdb/tmdb_image_size.dart';
import 'package:movify/core/utils/extensions/nullable_string_extension.dart';
import 'package:movify/features/reminders/domain/entities/reminder.dart';

/// Home card for a reminder (Figma "continue Exploring Card"): wide image, a
/// blurred release-date strip over its bottom edge, and the title below.
class ComingUpCard extends StatelessWidget {
  const ComingUpCard({super.key, required this.reminder, required this.onTap});

  static const double width = 197;
  static const double imageHeight = 108;

  final Reminder reminder;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final text = Theme.of(context).textTheme;
    final image =
        reminder.backdropPath.nonEmptyOrNull ??
        reminder.posterPath.nonEmptyOrNull;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: width,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(Radii.md),
              child: SizedBox(
                height: imageHeight,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    ColoredBox(
                      color: colors.surfacePlaceholderImage,
                      child: image == null
                          ? null
                          : CachedNetworkImage(
                              imageUrl: tmdbImageSize(
                                TmdbImageSize.w300,
                                image,
                              ),
                              fit: BoxFit.cover,
                              alignment: Alignment.topCenter,
                              errorWidget: (_, _, _) =>
                                  const SizedBox.shrink(),
                            ),
                    ),
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: ColoredBox(
                        color: colors.surfaceBlurBackground,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            vertical: Space.xsm,
                          ),
                          child: Center(
                            heightFactor: 1,
                            child: Text(
                              DateFormat('d MMM y').format(
                                reminder.releaseDate,
                              ),
                              style: text.labelSmall?.copyWith(
                                color: colors.textOnImage,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: Space.sm),
            Text(
              reminder.label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: text.labelSmall?.copyWith(color: colors.textContrast),
            ),
          ],
        ),
      ),
    );
  }
}
