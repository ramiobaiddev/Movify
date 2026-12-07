import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/tokens/app_colors.dart';
import 'package:movify/core/design_system/tokens/radii.dart';
import 'package:movify/core/design_system/tokens/spacing.dart';

/// Placeholder matching [PosterCard]: a 2:3 poster box with title and subtitle
/// bars directly below it.
class PosterCardSkeleton extends StatelessWidget {
  const PosterCardSkeleton({
    super.key,
    this.width,
    this.borderRadius = Radii.lg,
    this.aspectRatio = 2 / 3,
  });

  final double? width;
  final double borderRadius;
  final double aspectRatio;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    Widget skeleton = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        AspectRatio(
          aspectRatio: aspectRatio,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: colors.surfacePlaceholderImage,
              borderRadius: BorderRadius.circular(borderRadius),
            ),
          ),
        ),
        const SizedBox(height: Space.sm),
        DecoratedBox(
          decoration: BoxDecoration(
            color: colors.surfacePlaceholderImage,
            borderRadius: BorderRadius.circular(Radii.sm),
          ),
          child: const SizedBox(height: 14, width: double.infinity),
        ),
        const SizedBox(height: Space.xsm),
        DecoratedBox(
          decoration: BoxDecoration(
            color: colors.surfacePlaceholderImage,
            borderRadius: BorderRadius.circular(Radii.sm),
          ),
          child: const SizedBox(height: 12, width: 60),
        ),
      ],
    );

    if (width != null) {
      skeleton = SizedBox(width: width, child: skeleton);
    }

    return skeleton;
  }
}
