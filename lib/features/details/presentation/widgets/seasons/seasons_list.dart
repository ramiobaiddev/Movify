import 'package:flutter/material.dart';
import 'package:movify/core/design_system/tokens/app_colors.dart';
import 'package:movify/core/design_system/tokens/spacing.dart';
import 'package:movify/features/details/presentation/models/details_content.dart';
import 'package:movify/features/details/presentation/widgets/seasons/season_tile.dart';
import 'package:movify/features/details/presentation/widgets/seasons/sort_toggle.dart';

class _SeasonsList extends StatefulWidget {
  const _SeasonsList({required this.seasons, required this.currentNumber});

  final List<SeasonItem> seasons;
  final int currentNumber;

  @override
  State<_SeasonsList> createState() => _SeasonsListState();
}

class _SeasonsListState extends State<_SeasonsList> {
  bool _newestFirst = true;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final text = Theme.of(context).textTheme;
    final sorted = [...widget.seasons]
      ..sort(
        (a, b) => _newestFirst
            ? b.number.compareTo(a.number)
            : a.number.compareTo(b.number),
      );

    return ListView.builder(
      shrinkWrap: true,
      physics: const BouncingScrollPhysics(),
      itemCount: sorted.length + 1,
      itemBuilder: (context, index) {
        if (index == 0) {
          return Padding(
            padding: const EdgeInsets.only(bottom: Space.lg),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Watching Season ${widget.currentNumber}',
                  style: text.bodyMedium?.copyWith(color: colors.textContrast),
                ),
                SortToggle(
                  newestFirst: _newestFirst,
                  onTap: () => setState(() => _newestFirst = !_newestFirst),
                ),
              ],
            ),
          );
        }
        final season = sorted[index - 1];

        return Padding(
          padding: const EdgeInsets.only(bottom: Space.md),
          child: SeasonTile(
            season: season,
            selected: season.number == widget.currentNumber,
            onTap: () =>
                Navigator.of(context, rootNavigator: true).pop(season.number),
          ),
        );
      },
    );
  }
}
