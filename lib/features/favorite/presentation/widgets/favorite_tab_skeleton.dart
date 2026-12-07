import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/features/see_all/presentation/widgets/grid/see_all_grid_skeleton.dart';
import 'package:movify/shared/presentation/widgets/layout/poster_grid_layout.dart';

/// Loading placeholder matching the responsive favorites poster grid.
class FavoriteTabSkeleton extends StatelessWidget {
  const FavoriteTabSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    final layout = PosterGridLayout.of(context);

    return SingleChildScrollView(
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(Space.lg, Space.lg, Space.lg, 0),
      child: SeeAllGridSkeleton(
        columns: layout.columns,
        childAspectRatio: layout.childAspectRatio,
      ),
    );
  }
}
