import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/tokens/motion.dart';
import 'package:movify/features/favorite/domain/entities/favorite_entity.dart';

/// Poster grid that lets a removed favorite fade and shrink away before the
/// grid closes the gap, instead of the whole grid jumping.
///
/// Flutter has no animated grid sliver, so a removed item stays in the grid as
/// a non-tappable "ghost" for one short animation and is then dropped.
class FavoritesGrid extends StatefulWidget {
  const FavoritesGrid({
    super.key,
    required this.items,
    required this.delegate,
    required this.itemBuilder,
  });

  final List<FavoriteEntity> items;
  final SliverGridDelegate delegate;
  final Widget Function(BuildContext context, FavoriteEntity item) itemBuilder;

  /// More removals than this at once (e.g. a sign-out swapping the whole list)
  /// are not animated.
  static const int _maxGhosts = 3;

  @override
  State<FavoritesGrid> createState() => _FavoritesGridState();
}

class _Slot {
  const _Slot(this.item, {this.leaving = false});

  final FavoriteEntity item;
  final bool leaving;
}

class _FavoritesGridState extends State<FavoritesGrid> {
  late List<_Slot> _slots = [for (final i in widget.items) _Slot(i)];
  Timer? _cleanup;

  static String _key(FavoriteEntity f) =>
      '${f.contentType.name}_${f.specificId}';

  @override
  void didUpdateWidget(FavoritesGrid oldWidget) {
    super.didUpdateWidget(oldWidget);
    final nextKeys = {for (final i in widget.items) _key(i)};
    final removed = <int, FavoriteEntity>{};
    for (var i = 0; i < _slots.length; i++) {
      final slot = _slots[i];
      if (!slot.leaving && !nextKeys.contains(_key(slot.item))) {
        removed[i] = slot.item;
      }
    }

    final next = [for (final i in widget.items) _Slot(i)];
    if (removed.isNotEmpty && removed.length <= FavoritesGrid._maxGhosts) {
      for (final entry in removed.entries) {
        next.insert(
          entry.key.clamp(0, next.length),
          _Slot(entry.value, leaving: true),
        );
      }
      _cleanup?.cancel();
      _cleanup = Timer(Motion.short, () {
        if (mounted) {
          setState(() => _slots = [for (final i in widget.items) _Slot(i)]);
        }
      });
    }
    _slots = next;
  }

  @override
  void dispose() {
    _cleanup?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => SliverGrid.builder(
    gridDelegate: widget.delegate,
    itemCount: _slots.length,
    itemBuilder: (context, index) {
      final slot = _slots[index];
      final card = widget.itemBuilder(context, slot.item);
      if (!slot.leaving) {
        return card;
      }

      return TweenAnimationBuilder<double>(
        key: ValueKey('leaving_${_key(slot.item)}'),
        tween: Tween(begin: 1, end: 0),
        duration: Motion.resolve(context, Motion.short),
        curve: Motion.exit,
        child: IgnorePointer(child: card),
        builder: (context, value, child) => FadeTransition(
          opacity: AlwaysStoppedAnimation<double>(value),
          child: Transform.scale(scale: 0.9 + 0.1 * value, child: child),
        ),
      );
    },
  );
}
