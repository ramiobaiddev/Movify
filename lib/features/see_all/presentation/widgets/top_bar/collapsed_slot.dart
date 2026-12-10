import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/tokens/motion.dart';

/// True once the enclosing [SliverAppBar] has collapsed to its pinned height.
bool isHeroBarCollapsed(BuildContext context) {
  final settings = context
      .dependOnInheritedWidgetOfExactType<FlexibleSpaceBarSettings>();
  return settings != null &&
      settings.currentExtent <= settings.minExtent + kToolbarHeight * 0.4;
}

class CollapsedSlot extends StatelessWidget {
  const CollapsedSlot({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final collapsed = isHeroBarCollapsed(context);

    return IgnorePointer(
      ignoring: !collapsed,
      child: ExcludeSemantics(
        excluding: !collapsed,
        child: AnimatedOpacity(
          opacity: collapsed ? 1 : 0,
          duration: Motion.resolve(context, Motion.short),
          child: child,
        ),
      ),
    );
  }
}
