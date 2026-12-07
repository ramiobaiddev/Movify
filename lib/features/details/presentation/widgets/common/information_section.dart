import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/features/details/presentation/models/details_content.dart';
import 'package:movify/l10n/app_localizations.dart';
import 'package:movify/shared/presentation/widgets/common/section_title.dart';

/// Label and value rows with a divider under each.
class InformationSection extends StatelessWidget {
  const InformationSection({super.key, required this.rows});

  final List<InfoRow> rows;

  @override
  Widget build(BuildContext context) {
    if (rows.isEmpty) {
      return const SizedBox.shrink();
    }
    final colors = context.colors;
    final textTheme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context)!;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: Space.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionTitle(l10n.information),
          const SizedBox(height: Space.lg),
          for (final row in rows)
            Padding(
              padding: const EdgeInsets.only(bottom: Space.md),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        _localizedLabel(row.label, l10n),
                        style: textTheme.bodyLarge?.copyWith(
                          color: colors.textPrimary,
                        ),
                      ),
                      const SizedBox(width: Space.lg),
                      Flexible(
                        child: Text(
                          row.value,
                          style: textTheme.bodyLarge?.copyWith(
                            color: colors.textContrast,
                          ),
                          textAlign: TextAlign.end,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: Space.sm),
                  Divider(
                    height: 1,
                    thickness: 1,
                    color: colors.surfaceDivider,
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

String _localizedLabel(String label, AppLocalizations l10n) => switch (label) {
  'Country' => l10n.country,
  'Language' => l10n.language,
  'Company' => l10n.company,
  'Status' => l10n.status,
  'Budget' => l10n.budget,
  'Revenue' => l10n.revenue,
  'Runtime' => l10n.runtime,
  'Release date' => l10n.releaseDate,
  'Episodes' => l10n.episodes,
  'Total runtime' => l10n.totalRuntime,
  'First air date' => l10n.firstAirDate,
  'Last air date' => l10n.lastAirDate,
  'Seasons' => l10n.seasons,
  _ => label,
};
