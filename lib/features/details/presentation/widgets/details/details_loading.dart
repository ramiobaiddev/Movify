import 'package:material_ui/material_ui.dart';
import 'package:movify/config/animations/widgets/shimmer_loading.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/features/details/presentation/core/details_data_navigation.dart';
import 'package:movify/features/details/presentation/widgets/common/details_title_block.dart';
import 'package:movify/features/details/presentation/widgets/common/placeholder_block.dart';
import 'package:movify/features/details/presentation/widgets/details/cast_placeholder.dart';
import 'package:movify/features/details/presentation/widgets/details/chips_placeholder.dart';
import 'package:movify/shared/presentation/widgets/layout/screen_gutter.dart';

/// Title from the navigation data plus grey blocks where the sections go.
class DetailsSkeletonLoading extends StatelessWidget {
  const DetailsSkeletonLoading({super.key, required this.data});

  final DetailsNavigationData data;

  @override
  Widget build(BuildContext context) {
    final (title, date, rating) = switch (data) {
      MovieNavData(:final title, :final date, :final rating) => (
        title,
        date,
        rating,
      ),
      SeriesNavData(:final title, :final date, :final rating) => (
        title,
        date,
        rating,
      ),
      _ => ('', null, null),
    };
    final year = date != null && date.length >= 4 ? date.substring(0, 4) : null;

    return ScreenGutter(
      child: Column(
        crossAxisAlignment: .start,
        children: [
          DetailsTitleBlock(
            title: title,
            meta: [?year],
            rating: rating != null && rating > 0 ? rating : null,
            countUpRating: true,
          ),
          const SizedBox(height: Space.x2xl),
          const ShimmerLoading(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ChipsPlaceholder(),
                SizedBox(height: Space.x2xl),
                PlaceholderBlock(width: 140, height: 24),
                SizedBox(height: Space.sm),
                PlaceholderBlock(width: double.infinity, height: 96),
                SizedBox(height: Space.x2xl),
                PlaceholderBlock(width: 160, height: 24),
                SizedBox(height: Space.lg),
                CastPlaceholder(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
