import 'package:cached_network_image/cached_network_image.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/features/details/presentation/models/details_content.dart';
import 'package:movify/shared/presentation/widgets/cards/person_avatar.dart';
import 'package:movify/shared/presentation/widgets/common/expandable_text.dart';

/// One user review: avatar, name, date, rating and the text (4 lines, then
/// Read more).
class ReviewCard extends StatelessWidget {
  const ReviewCard({super.key, required this.review});

  final ReviewItem review;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textTheme = Theme.of(context).textTheme;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final date = review.createdAt;
    final rating = review.rating;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.surfaceCommentCard,
        borderRadius: BorderRadius.circular(Radii.md),
        border: Border.all(color: colors.surfaceDivider.withValues(alpha: 0.4)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(Space.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                ExcludeSemantics(child: _Avatar(path: review.avatarPath)),
                const SizedBox(width: Space.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        review.author,
                        style: textTheme.labelLarge?.copyWith(
                          color: colors.textPrimary,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      if (date != null) ...[
                        const SizedBox(height: Space.xsm),
                        Text(
                          DateFormat.yMMMd(locale).format(date),
                          style: textTheme.bodySmall?.copyWith(
                            color: colors.textContrast,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                if (rating != null) ...[
                  const SizedBox(width: Space.md),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      color: colors.surfaceContainerTonal,
                      borderRadius: BorderRadius.circular(Radii.full),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: Space.sm,
                        vertical: Space.xsm,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          ExcludeSemantics(
                            child: Icon(
                              Icons.star_rounded,
                              size: 16,
                              color: colors.statusWarning,
                            ),
                          ),
                          const SizedBox(width: Space.xsm),
                          Text(
                            rating.toStringAsFixed(1),
                            style: textTheme.labelMedium?.copyWith(
                              color: colors.textPrimary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ],
            ),
            const SizedBox(height: Space.md),
            ExpandableText(text: review.content, maxLines: 4),
          ],
        ),
      ),
    );
  }
}

class _Avatar extends StatelessWidget {
  const _Avatar({required this.path});

  final String? path;

  static const double _size = 48;

  @override
  Widget build(BuildContext context) {
    final value = path;
    if (value != null && value.startsWith('http')) {
      return ClipOval(
        child: CachedNetworkImage(
          imageUrl: value,
          width: _size,
          height: _size,
          memCacheWidth: (_size * MediaQuery.devicePixelRatioOf(context))
              .round(),
          fit: BoxFit.cover,
          placeholder: (_, _) => const PersonAvatar(profilePath: null),
          errorWidget: (_, _, _) => const PersonAvatar(profilePath: null),
        ),
      );
    }
    return PersonAvatar(profilePath: value);
  }
}
