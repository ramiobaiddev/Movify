import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';

/// The TMDB rating as a pill: a star and the score. With [onTap] it also
/// shows a chevron, to say that the reviews are one tap away.
class RatingPill extends StatelessWidget {
  const RatingPill({
    super.key,
    required this.rating,
    this.onTap,
    this.countUp = false,
  });

  final double rating;
  final VoidCallback? onTap;

  /// Counts up from zero to [rating] when the pill first appears.
  final bool countUp;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textTheme = Theme.of(context).textTheme;
    const radius = BorderRadius.all(Radius.circular(Radii.full));

    return Material(
      color: colors.surfaceContainerTonal,
      borderRadius: radius,
      child: InkWell(
        onTap: onTap,
        borderRadius: radius,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: Space.md,
            vertical: Space.xsm,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.star_rounded, size: 18, color: colors.statusWarning),
              const SizedBox(width: Space.xsm),
              TweenAnimationBuilder<double>(
                tween: Tween(begin: countUp ? 0 : rating, end: rating),
                duration: Motion.resolve(context, Motion.medium),
                curve: Motion.enter,
                builder: (context, value, _) => Text(
                  value.toStringAsFixed(1),
                  style: textTheme.labelLarge?.copyWith(
                    color: colors.textPrimary,
                  ),
                ),
              ),
              if (onTap != null) ...[
                const SizedBox(width: Space.xsm),
                Icon(
                  Icons.chevron_right_rounded,
                  size: 18,
                  color: colors.iconSecondary,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
