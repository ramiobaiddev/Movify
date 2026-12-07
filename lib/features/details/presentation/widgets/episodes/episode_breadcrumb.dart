import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';

/// Breadcrumb row at the top of [EpisodeViewBody]:
/// `Series Name > Season X`, where each segment opens its own screen.
class EpisodeBreadcrumb extends StatelessWidget {
  const EpisodeBreadcrumb({
    super.key,
    required this.seriesTitle,
    required this.seasonTitle,
    required this.onSeries,
    required this.onSeason,
  });

  final String? seriesTitle;
  final String seasonTitle;
  final VoidCallback onSeries;
  final VoidCallback onSeason;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final hasSeries = seriesTitle != null && seriesTitle!.isNotEmpty;

    return Wrap(
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: Space.xsm,
      runSpacing: Space.xsm,
      children: [
        if (hasSeries) ...[
          _BreadcrumbLink(label: seriesTitle!, onTap: onSeries),
          Icon(
            Icons.chevron_right_rounded,
            size: 16,
            color: colors.textPrimary,
          ),
        ],
        _BreadcrumbLink(label: seasonTitle, onTap: onSeason),
        Icon(Icons.chevron_right_rounded, size: 16, color: colors.textPrimary),
      ],
    );
  }
}

class _BreadcrumbLink extends StatelessWidget {
  const _BreadcrumbLink({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    behavior: HitTestBehavior.opaque,
    child: Text(
      label,
      style: Theme.of(
        context,
      ).textTheme.titleSmall?.copyWith(color: context.colors.textSecondary),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    ),
  );
}
