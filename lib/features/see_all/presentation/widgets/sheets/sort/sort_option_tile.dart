import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';

/// Reusable sort option tile with directional arrow toggle.
class SortOptionTile extends StatelessWidget {
  const SortOptionTile({
    super.key,
    required this.title,
    required this.directionLabel,
    required this.isSelected,
    required this.isAscending,
    required this.onTap,
  });

  final String title;
  final String directionLabel;
  final bool isSelected;
  final bool isAscending;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textTheme = Theme.of(context).textTheme;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(Radii.md),
        child: Ink(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(
            horizontal: Space.md,
            vertical: Space.md,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(Radii.md),
            color: isSelected ? colors.surfaceCommentCard : null,
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      title,
                      style: textTheme.titleSmall?.copyWith(
                        color: isSelected
                            ? colors.textPrimary
                            : colors.textContrast,
                      ),
                    ),
                    const SizedBox(height: 2),
                  ],
                ),
              ),
              const SizedBox(width: Space.sm),
              if (isSelected)
                Icon(
                  isAscending
                      ? Icons.arrow_downward_rounded
                      : Icons.arrow_upward_rounded,
                  color: colors.iconSecondary,
                  size: 24,
                )
              else
                const SizedBox(width: 36, height: 36),
            ],
          ),
        ),
      ),
    );
  }
}
