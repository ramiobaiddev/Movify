import 'package:material_ui/material_ui.dart';
import 'package:movify/config/animations/widgets/shimmer_loading.dart';
import 'package:movify/core/design_system/design_system.dart';

/// Skeleton loader for responsive poster grid on first page load.
class SeeAllGridSkeleton extends StatelessWidget {
  const SeeAllGridSkeleton({
    super.key,
    required this.columns,
    required this.childAspectRatio,
    this.itemCount = 6,
  });

  final int columns;
  final double childAspectRatio;
  final int itemCount;

  @override
  Widget build(BuildContext context) => ShimmerLoading(
    child: GridView.builder(
      padding: const EdgeInsets.symmetric(horizontal: Space.lg),
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: columns,
        crossAxisSpacing: Space.md,
        mainAxisSpacing: Space.lg,
        childAspectRatio: childAspectRatio,
      ),
      itemCount: itemCount,
      itemBuilder: (_, _) => const PosterCardSkeleton(),
    ),
  );
}
