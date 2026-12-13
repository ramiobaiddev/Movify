import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/features/details/presentation/mappers/formatters.dart';
import 'package:movify/features/details/presentation/widgets/common/centered_status.dart';
import 'package:movify/l10n/app_localizations.dart';

/// Calm empty state shown when a season has no released episodes yet.
class SeasonEmptyEpisodes extends StatelessWidget {
  const SeasonEmptyEpisodes({super.key, this.airDate});

  final String? airDate;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textTheme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context)!;
    final parsed = parseDate(airDate);

    return CenteredStatus(
      child: Entrance(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: Space.xl),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.schedule_rounded,
                size: 36,
                color: colors.iconSecondary,
              ),
              const SizedBox(height: Space.md),
              Text(
                l10n.noEpisodesAvailable,
                textAlign: TextAlign.center,
                style: textTheme.titleSmall?.copyWith(
                  color: colors.textPrimary,
                ),
              ),
              if (parsed != null) ...[
                const SizedBox(height: Space.xsm),
                Text(
                  formatDate(parsed),
                  textAlign: TextAlign.center,
                  style: textTheme.bodySmall?.copyWith(
                    color: colors.textContrast,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
