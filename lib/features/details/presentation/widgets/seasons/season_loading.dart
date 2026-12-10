import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/tokens/spacing.dart';
import 'package:movify/features/details/presentation/core/details_data_navigation.dart';
import 'package:movify/features/details/presentation/widgets/common/centered_status.dart';
import 'package:movify/features/details/presentation/widgets/common/details_title_block.dart';
import 'package:movify/shared/presentation/widgets/layout/screen_gutter.dart';

/// Season name from the navigation data plus a spinner while loading.
class SeasonSkeletonLoading extends StatelessWidget {
  const SeasonSkeletonLoading({super.key, required this.data});

  final SeasonNavData data;

  @override
  Widget build(BuildContext context) {
    final rating = data.rating;

    return Column(
      children: [
        const SizedBox(height: Space.x2xl),
        ScreenGutter(
          child: DetailsTitleBlock(
            title: data.seasonName ?? 'Season ${data.seasonNumber}',
            meta: const [],
            rating: rating != null && rating > 0 ? rating : null,
          ),
        ),
        const CenteredStatus(),
      ],
    );
  }
}
