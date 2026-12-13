import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/tokens/spacing.dart';
import 'package:movify/features/home/presentation/widgets/rows/poster_row_metrics.dart';

/// Column count and card shape for a full-width poster grid with `Space.lg`
/// screen padding. Shared by Search, See all and Favorites.
class PosterGridLayout {
  const PosterGridLayout._({
    required this.columns,
    required this.childAspectRatio,
    required this.cardWidth,
    required this.cardHeight,
  });

  factory PosterGridLayout.of(
    BuildContext context, {
    int mobileColumns = 3,
  }) {
    final screenWidth = MediaQuery.widthOf(context);
    final columns = screenWidth >= 600 ? 4 : mobileColumns;
    final cardWidth =
        (screenWidth - (Space.lg * 2) - ((columns - 1) * Space.md)) / columns;
    final cardHeight = PosterRowMetrics.height(context, width: cardWidth);

    return PosterGridLayout._(
      columns: columns,
      childAspectRatio: cardWidth / cardHeight,
      cardWidth: cardWidth,
      cardHeight: cardHeight,
    );
  }

  final int columns;
  final double childAspectRatio;
  final double cardWidth;
  final double cardHeight;

  SliverGridDelegate get delegate => SliverGridDelegateWithFixedCrossAxisCount(
    crossAxisCount: columns,
    crossAxisSpacing: Space.md,
    mainAxisSpacing: Space.lg,
    childAspectRatio: childAspectRatio,
  );
}
