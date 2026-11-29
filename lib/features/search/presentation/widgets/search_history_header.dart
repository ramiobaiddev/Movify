import 'package:flutter/material.dart';
import 'package:movify/core/design_system/design_system.dart';

/// Header row for [SearchHistoryList] with the "History" title and
/// "clear all" action.
class SearchHistoryHeader extends StatelessWidget {
  const SearchHistoryHeader({super.key, required this.onClearAll});

  final VoidCallback onClearAll;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textTheme = Theme.of(context).textTheme;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'History',
          style: textTheme.titleMedium?.copyWith(color: colors.textPrimary),
        ),
        TextButton(
          onPressed: onClearAll,
          style: TextButton.styleFrom(
            padding: EdgeInsets.zero,
            minimumSize: Size.zero,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
          child: Text(
            'clear all',
            style: textTheme.labelMedium?.copyWith(
              color: colors.primaryDefault,
            ),
          ),
        ),
      ],
    );
  }
}
