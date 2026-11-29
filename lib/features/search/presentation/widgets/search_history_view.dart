import 'package:flutter/material.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/features/search/domain/entities/search_history_entity.dart';
import 'package:movify/features/search/presentation/widgets/search_history_empty_state.dart';
import 'package:movify/features/search/presentation/widgets/search_history_list.dart';

/// Displays the user's recent searches matching Figma node `784:9166`.
class SearchHistoryView extends StatelessWidget {
  const SearchHistoryView({
    super.key,
    required this.history,
    required this.onItemTap,
    required this.onItemDelete,
    required this.onClearAll,
  });

  final List<SearchHistoryEntity> history;
  final ValueChanged<SearchHistoryEntity> onItemTap;
  final ValueChanged<SearchHistoryEntity> onItemDelete;
  final VoidCallback onClearAll;

  @override
  Widget build(BuildContext context) => AnimatedSwitcher(
    duration: Motion.durationSlow,
    switchInCurve: Curves.easeOut,
    switchOutCurve: Curves.easeIn,
    transitionBuilder: (child, animation) => FadeTransition(
      opacity: animation,
      child: SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0, 0.03),
          end: Offset.zero,
        ).animate(animation),
        child: child,
      ),
    ),
    child: history.isEmpty
        ? const SearchHistoryEmptyState(key: ValueKey('empty'))
        : SearchHistoryList(
            key: const ValueKey('history'),
            history: history,
            onItemTap: onItemTap,
            onItemDelete: onItemDelete,
            onClearAll: onClearAll,
          ),
  );
}
