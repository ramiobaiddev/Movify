import 'package:flutter/material.dart';
import 'package:movify/constants/welcome_assets.dart';
import 'package:movify/features/onboarding/presentation/widgets/infinite_scrolling_list_view.dart';

/// Three columns of posters drifting upward at different speeds.
class PosterWaterfall extends StatelessWidget {
  const PosterWaterfall({super.key});

  static const _itemExtent = 166.0;
  static const _baseOffset = 5000.0;

  @override
  Widget build(BuildContext context) => const Row(
    children: [
      Expanded(
        child: InfiniteScrollingListView(
          posters: WelcomeAssets.column1Posters,
          speed: 25,
          initialScrollOffset: _baseOffset,
        ),
      ),
      Expanded(
        child: InfiniteScrollingListView(
          posters: WelcomeAssets.column2Posters,
          speed: 20,
          initialScrollOffset: _baseOffset + _itemExtent * 3.5,
        ),
      ),
      Expanded(
        child: InfiniteScrollingListView(
          posters: WelcomeAssets.column3Posters,
          speed: 16,
          initialScrollOffset: _baseOffset + _itemExtent * 6.8,
        ),
      ),
    ],
  );
}
