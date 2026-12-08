import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/tokens/motion.dart';

/// Softly fades [child] in each time [index] changes, so switching tabs does
/// not cut. The tabs themselves keep their state; only the opacity animates.
/// Skipped under reduced motion.
class TabFade extends StatefulWidget {
  const TabFade({super.key, required this.index, required this.child});

  final int index;
  final Widget child;

  @override
  State<TabFade> createState() => _TabFadeState();
}

class _TabFadeState extends State<TabFade> with SingleTickerProviderStateMixin {
  /// Where the fade starts. Not zero: a tab never goes fully blank.
  static const double _startOpacity = 0.55;

  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: Motion.short,
    value: 1,
  );
  late final Animation<double> _opacity = Tween<double>(
    begin: _startOpacity,
    end: 1,
  ).animate(CurvedAnimation(parent: _controller, curve: Motion.enter));

  @override
  void didUpdateWidget(TabFade oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.index != widget.index && !Motion.reduced(context)) {
      _controller.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) =>
      FadeTransition(opacity: _opacity, child: widget.child);
}
