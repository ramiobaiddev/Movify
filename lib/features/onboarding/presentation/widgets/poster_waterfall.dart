import 'package:material_ui/material_ui.dart';
import 'package:movify/constants/welcome_assets.dart';
import 'package:movify/features/onboarding/presentation/widgets/infinite_scrolling_list_view.dart';

/// Columns of posters drifting upward at different speeds. Scales column count
/// and poster height with available width so tiles stay portrait on tablets.
class PosterWaterfall extends StatelessWidget {
  const PosterWaterfall({super.key});

  static const _targetColumnWidth = 140.0;
  static const _posterAspectRatio = 1.35;
  static const _baseOffset = 5000.0;

  static const _posterColumns = [
    WelcomeAssets.column1Posters,
    WelcomeAssets.column2Posters,
    WelcomeAssets.column3Posters,
  ];
  static const _speeds = [25, 20, 16, 22, 18, 24];
  static const _offsetMultipliers = [0.0, 3.5, 6.8, 1.7, 5.1, 8.2];

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final columnCount = (constraints.maxWidth / _targetColumnWidth)
          .floor()
          .clamp(3, _speeds.length);
      final tileWidth = constraints.maxWidth / columnCount;
      final itemExtent = tileWidth * _posterAspectRatio;

      return Row(
        children: [
          for (var i = 0; i < columnCount; i++)
            Expanded(
              child: InfiniteScrollingListView(
                posters: _posterColumns[i % _posterColumns.length],
                speed: _speeds[i],
                itemExtent: itemExtent,
                tileWidth: tileWidth,
                initialScrollOffset:
                    _baseOffset + itemExtent * _offsetMultipliers[i],
              ),
            ),
        ],
      );
    },
  );
}
