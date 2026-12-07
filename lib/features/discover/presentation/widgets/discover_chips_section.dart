import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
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
        _ChipRow(
          labels: labels.sublist(0, firstRowCount),
          startIndex: 0,
          onTap: onTap,
        ),
        if (firstRowCount < labels.length) ...[
          const SizedBox(height: Space.sm),
          _ChipRow(
            labels: labels.sublist(firstRowCount),
            startIndex: firstRowCount,
            onTap: onTap,
          ),
        ],
      ],
    );
  }
}

class _ChipRow extends StatelessWidget {
  const _ChipRow({
    required this.labels,
    required this.startIndex,
    required this.onTap,
  });

  final List<String> labels;
  final int startIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) => Row(
    spacing: Space.sm,
    children: [
      for (var i = 0; i < labels.length; i++)
        Expanded(
          child: _OutlinedFilterButton(
            label: labels[i],
            onTap: () => onTap(startIndex + i),
          ),
        ),
    ],
  );
}

class _OutlinedFilterButton extends StatelessWidget {
  const _OutlinedFilterButton({required this.label, required this.onTap});

  static const double _height = 44;

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: DecoratedBox(
        decoration: BoxDecoration(
          border: Border.all(color: colors.primaryDefault),
          borderRadius: BorderRadius.circular(Radii.sm),
        ),
        child: SizedBox(
          height: _height,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: Space.md),
            child: Center(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(fontWeight: .w600),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
