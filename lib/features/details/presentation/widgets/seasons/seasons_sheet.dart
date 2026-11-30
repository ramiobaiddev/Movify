import 'package:flutter/material.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/features/details/presentation/models/details_content.dart';
import 'package:movify/features/details/presentation/widgets/seasons/sort_toggle.dart';
import 'package:movify/shared/presentation/widgets/bottom_sheet/app_bottom_sheet.dart';
import 'package:movify/shared/presentation/widgets/bottom_sheet/app_selection_bottom_sheet.dart';

/// Picker with every season. Returns the chosen season, or null when nothing
/// changed.
Future<SeasonItem?> showSeasonsSheet(
  BuildContext context, {
  required List<SeasonItem> seasons,
  required int currentNumber,
}) async {
  final scrollable = seasons.length > 6;
  final picked = await AppBottomSheet.show<int>(
    context,
    title: 'Seasons',
    isScrollable: scrollable,
    lazyList: scrollable,
    child: _SeasonsList(
      seasons: seasons,
      currentNumber: currentNumber,
      scrollable: scrollable,
    ),
  );
  if (picked == null || picked == currentNumber) {
    return null;
  }
  return seasons.firstWhere((s) => s.number == picked);
}

class _SeasonsList extends StatefulWidget {
  const _SeasonsList({
    required this.seasons,
    required this.currentNumber,
    required this.scrollable,
  });

  final List<SeasonItem> seasons;
  final int currentNumber;
  final bool scrollable;

  @override
  State<_SeasonsList> createState() => _SeasonsListState();
}

class _SeasonsListState extends State<_SeasonsList> {
  bool _newestFirst = true;

  @override
  Widget build(BuildContext context) {
    final sorted = [...widget.seasons]
      ..sort(
        (a, b) => _newestFirst
            ? b.number.compareTo(a.number)
            : a.number.compareTo(b.number),
      );
    final selection = AppSelectionBottomSheet<int>(
      selectedValue: widget.currentNumber,
      scrollable: widget.scrollable,
      options: [
        for (final season in sorted)
          AppSelectionOption<int>(
            season.name,
            season.number,
            subtitle: season.episodeCount == null
                ? null
                : '${season.episodeCount} episodes',
          ),
      ],
    );

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Align(
          alignment: Alignment.centerRight,
          child: SortToggle(
            newestFirst: _newestFirst,
            onTap: () => setState(() => _newestFirst = !_newestFirst),
          ),
        ),
        const SizedBox(height: Space.md),
        if (widget.scrollable) Flexible(child: selection) else selection,
      ],
    );
  }
}
