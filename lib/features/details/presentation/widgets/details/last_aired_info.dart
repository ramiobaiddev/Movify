import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:movify/core/design_system/tokens/app_colors.dart';
import 'package:movify/core/design_system/tokens/spacing.dart';
import 'package:movify/features/details/presentation/models/details_content.dart';

class LastAiredInfo extends StatelessWidget {
  const LastAiredInfo({super.key, required this.episode});

  final EpisodeSummary episode;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final text = Theme.of(context).textTheme;
    final airDate = episode.airDate;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          episode.code,
          style: text.bodySmall?.copyWith(color: colors.textContrast),
        ),
        const SizedBox(height: Space.sm),
        Text(
          episode.name,
          style: text.titleSmall?.copyWith(color: colors.textPrimary),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        if (airDate != null) ...[
          const SizedBox(height: Space.sm),
          Text(
            'Aired ${DateFormat('d MMM y').format(airDate)}',
            style: text.bodySmall?.copyWith(color: colors.textContrast),
          ),
        ],
      ],
    );
  }
}
