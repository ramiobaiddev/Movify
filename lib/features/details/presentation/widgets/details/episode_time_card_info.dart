import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/tokens/app_colors.dart';
import 'package:movify/core/design_system/tokens/spacing.dart';
import 'package:movify/features/details/presentation/models/details_content.dart';

class EpisodeTimeCardInfo extends StatelessWidget {
  const EpisodeTimeCardInfo({super.key, required this.episode, this.dateLabel});

  final EpisodeSummary episode;
  final String? dateLabel;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final text = Theme.of(context).textTheme;
    final airDate = episode.airDate;
    final formattedDate =
        dateLabel ??
        (airDate == null
            ? null
            : 'Aired ${DateFormat('d MMM y').format(airDate)}');

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          episode.code,
          style: text.bodySmall?.copyWith(
            color: colors.textContrast,
            fontFeatures: const [FontFeature.tabularFigures()],
          ),
        ),
        const SizedBox(height: Space.xsm),
        Text(
          episode.name,
          style: text.titleSmall?.copyWith(color: colors.textPrimary),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        if (formattedDate != null) ...[
          const SizedBox(height: Space.xsm),
          Text(
            formattedDate,
            style: text.bodySmall?.copyWith(color: colors.textContrast),
          ),
        ],
      ],
    );
  }
}
