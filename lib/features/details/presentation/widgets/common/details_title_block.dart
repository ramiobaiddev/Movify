import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/features/details/presentation/widgets/common/coming_soon_badge.dart';
import 'package:movify/features/details/presentation/widgets/common/rating_pill.dart';

/// Title, the short facts under it (year, runtime...) as one muted line, and
/// a row of pills (rating, "Coming soon") under that.
///
/// While the screen is still loading it is built from the navigation data, so
/// the title is on screen from the first frame.
class DetailsTitleBlock extends StatelessWidget {
  const DetailsTitleBlock({
    super.key,
    required this.title,
    required this.meta,
    this.rating,
    this.onRatingTap,
    this.countUpRating = false,
    this.comingSoon = false,
    this.releaseLine,
  });

  final String title;
  final List<String> meta;
  final double? rating;

  /// Makes the rating pill tappable (e.g. to open the reviews).
  final VoidCallback? onRatingTap;

  /// Counts the rating up when the block first appears. Only the loading
  /// state sets this, so the loaded block does not count a second time.
  final bool countUpRating;

  /// Shows the green "Coming soon" badge next to the rating.
  final bool comingSoon;

  /// e.g. `Releases Wed, Nov 25 · in 12 days`.
  final String? releaseLine;

  void _copyTitle(BuildContext context) {
    Clipboard.setData(ClipboardData(text: title));
    HapticFeedback.selectionClick();
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 2),
          content: Row(
            children: [
              Icon(
                Icons.check_rounded,
                size: 18,
                color: context.colors.textOnImage,
              ),
              const SizedBox(width: Space.sm),
              Expanded(
                child: Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textTheme = Theme.of(context).textTheme;
    final factStyle = textTheme.labelMedium?.copyWith(
      color: colors.textContrast,
    );
    final hasStatusRow = comingSoon || releaseLine != null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: Space.x2xl),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: GestureDetector(
                onLongPress: () => _copyTitle(context),
                child: Text(title, style: textTheme.titleMedium),
              ),
            ),
            if (rating != null) ...[
              const SizedBox(width: Space.md),
              RatingPill(
                rating: rating!,
                onTap: onRatingTap,
                countUp: countUpRating,
              ),
            ],
          ],
        ),
        // One Text, so a narrow screen wraps it between words and never
        // leaves a dot alone at the end of a line.
        if (meta.isNotEmpty) ...[
          const SizedBox(height: Space.xsm),
          Text(meta.join(' · '), style: factStyle),
        ],
        if (hasStatusRow) ...[
          const SizedBox(height: Space.md),
          Wrap(
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: Space.sm,
            runSpacing: Space.sm,
            children: [
              if (comingSoon) const ComingSoonBadge(),
              if (releaseLine != null)
                Text(
                  releaseLine!,
                  style: textTheme.labelMedium?.copyWith(
                    color: colors.textContrast,
                  ),
                ),
            ],
          ),
        ],
      ],
    );
  }
}
