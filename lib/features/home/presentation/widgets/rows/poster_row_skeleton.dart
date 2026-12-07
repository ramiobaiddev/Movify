import 'package:material_ui/material_ui.dart';
import 'package:movify/config/animations/widgets/shimmer_loading.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/features/home/presentation/widgets/rows/poster_row_metrics.dart';

/// Placeholder shown while a row's first page loads, using one shared shimmer
/// pass over static boxes.
class PosterRowSkeleton extends StatelessWidget {
  const PosterRowSkeleton({
    super.key,
    this.posterWidth = PosterRowMetrics.posterWidth,
  });

  final double posterWidth;

  @override
  Widget build(BuildContext context) => ShimmerLoading(
    child: ListView.separated(
      scrollDirection: Axis.horizontal,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: Space.lg),
      itemCount: 6,
      separatorBuilder: (_, _) => const SizedBox(width: Space.md),
      itemBuilder: (_, _) => PosterCardSkeleton(width: posterWidth),
    ),
  );
}
