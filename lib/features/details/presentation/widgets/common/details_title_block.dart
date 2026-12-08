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

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textTheme = Theme.of(context).textTheme;
    final factStyle = textTheme.bodyLarge?.copyWith(color: colors.textContrast);
    final pills = <Widget>[
      if (rating != null) RatingPill(
          rating: rating!,
          onTap: onRatingTap,
          countUp: countUpRating,
        ),
      if (comingSoon) const ComingSoonBadge(),
    ];

    return Column(
      children: [
        Text(
          title,
          style: textTheme.headlineMedium?.copyWith(color: colors.textPrimary),
          textAlign: TextAlign.center,
        ),
        // One Text, so a narrow screen wraps it between words and never
        // leaves a dot alone at the end of a line.
        if (meta.isNotEmpty) ...[
          const SizedBox(height: Space.xsm),
          Text(meta.join(' · '), style: factStyle, textAlign: TextAlign.center),
        ],
        if (pills.isNotEmpty) ...[
          const SizedBox(height: Space.md),
          Wrap(
            alignment: WrapAlignment.center,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: Space.sm,
            runSpacing: Space.sm,
            children: pills,
          ),
        ],
        if (releaseLine != null) ...[
          const SizedBox(height: Space.md),
          Text(
            releaseLine!,
            style: textTheme.labelMedium?.copyWith(color: colors.textContrast),
            textAlign: TextAlign.center,
          ),
        ],
      ],
    );
  }
}
