import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';

/// Swipe from trailing edge to remove. The row shrinks away with the gap under
/// it; the caller shows Undo. [onRemove] must take the item out of the list.
class SwipeToRemove extends StatelessWidget {
  const SwipeToRemove({
    super.key,
    required this.id,
    required this.onRemove,
    required this.child,
    this.gap = Space.sm,
  });

  final String id;
  final VoidCallback onRemove;
  final Widget child;

  /// Space under the row, removed together with it.
  final double gap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Dismissible(
      key: ValueKey(id),
      direction: DismissDirection.endToStart,
      resizeDuration: Motion.resolve(context, Motion.medium),
      onDismissed: (_) => onRemove(),
      background: Padding(
        padding: EdgeInsets.only(bottom: gap),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: colors.surfaceError,
            borderRadius: BorderRadius.circular(Radii.sm),
          ),
          child: Align(
            alignment: AlignmentDirectional.centerEnd,
            child: Padding(
              padding: const EdgeInsetsDirectional.only(end: Space.lg),
              child: Icon(Icons.delete_outline, color: colors.textOnImage),
            ),
          ),
        ),
      ),
      child: Padding(
        padding: EdgeInsets.only(bottom: gap),
        child: child,
      ),
    );
  }
}
