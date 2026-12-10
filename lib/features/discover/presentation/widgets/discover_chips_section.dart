import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/features/discover/presentation/widgets/chip_row.dart';
import 'package:movify/shared/presentation/widgets/common/section_title.dart';
import 'package:movify/shared/presentation/widgets/layout/size_config.dart';

/// Outlined 3 + 2 equal-width button grid (1 row of 5 on tablet).
/// Used for Genres and Travel Through Time.
class DiscoverChipsSection extends StatelessWidget {
  const DiscoverChipsSection({
    super.key,
    required this.title,
    required this.labels,
    required this.onTap,
    this.onTitleTap,
  });

  final String title;
  final List<String> labels;
  final ValueChanged<int> onTap;

  /// When set, the title shows an arrow and opens the full list.
  final VoidCallback? onTitleTap;

  @override
  Widget build(BuildContext context) {
    final isTablet = MediaQuery.widthOf(context) >= SizeConfig.tablet;
    final firstRowCount = isTablet || labels.length <= 3 ? labels.length : 3;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionTitle(title, onTap: onTitleTap),
        const SizedBox(height: Space.lg),
        ChipRow(
          labels: labels.sublist(0, firstRowCount),
          startIndex: 0,
          onTap: onTap,
        ),
        if (firstRowCount < labels.length) ...[
          const SizedBox(height: Space.sm),
          ChipRow(
            labels: labels.sublist(firstRowCount),
            startIndex: firstRowCount,
            onTap: onTap,
          ),
        ],
      ],
    );
  }
}
