import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/features/details/presentation/widgets/common/coming_soon_badge.dart';
import 'package:movify/features/details/presentation/widgets/common/rating.dart';

/// Title, the short facts under it (year, runtime...) and the rating.
///
/// While the screen is still loading it is built from the navigation data, so
/// the title is on screen from the first frame.
class DetailsTitleBlock extends StatelessWidget {
  const DetailsTitleBlock({
    super.key,
    required this.title,
    required this.meta,
    this.rating,
    this.comingSoon = false,
    this.releaseLine,
  });

  final String title;
  final List<String> meta;
  final double? rating;

  /// Shows the green "Coming soon" badge next to the rating.
  final bool comingSoon;

  /// e.g. `Releases Wed, Nov 25 · in 12 days`.
  final String? releaseLine;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textTheme = Theme.of(context).textTheme;
    final factStyle = textTheme.bodyLarge?.copyWith(color: colors.textContrast);
    final items = <Widget>[
      for (final fact in meta) Text(fact, style: factStyle),
      if (comingSoon) const ComingSoonBadge(),
      if (rating != null) Rating(rating: rating!),
    ];

    return Column(
      children: [
        Text(
          title,
          style: textTheme.headlineMedium?.copyWith(color: colors.textPrimary),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: Space.xsm),
        Wrap(
          alignment: WrapAlignment.center,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: Space.sm,
          runSpacing: Space.xsm,
          children: [
            for (var i = 0; i < items.length; i++) ...[
              if (i > 0) Text('·', style: factStyle),
              items[i],
            ],
          ],
        ),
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
