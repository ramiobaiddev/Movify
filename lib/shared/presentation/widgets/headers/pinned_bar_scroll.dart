import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/tokens/motion.dart';

/// A [CustomScrollView] with a bar that fades in at the top as the content's
/// own header buttons scroll away, and stays there. The fade follows the
/// scroll position, so it tracks the finger instead of switching on.
///
/// The bar draws its own status-bar inset and is [toolbarHeight] tall below it.
class PinnedBarScroll extends StatefulWidget {
  const PinnedBarScroll({super.key, required this.slivers, required this.bar});

  static const double toolbarHeight = kToolbarHeight;

  final List<Widget> slivers;
  final Widget bar;

  @override
  State<PinnedBarScroll> createState() => _PinnedBarScrollState();
}

class _PinnedBarScrollState extends State<PinnedBarScroll> {
  final _controller = ScrollController();
  final _progress = ValueNotifier<double>(0);

  /// Scroll distance over which the bar fades in, centred on the point where
  /// the header buttons have just left the screen.
  static const double _fadeRange = 48;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_onScroll);
  }

  void _onScroll() {
    final threshold =
        MediaQuery.paddingOf(context).top + PinnedBarScroll.toolbarHeight;
    final start = threshold - _fadeRange / 2;
    _progress.value = ((_controller.offset - start) / _fadeRange)
        .clamp(0.0, 1.0)
        .toDouble();
  }

  @override
  void dispose() {
    _controller
      ..removeListener(_onScroll)
      ..dispose();
    _progress.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Stack(
    children: [
      CustomScrollView(controller: _controller, slivers: widget.slivers),
      Positioned(
        top: 0,
        left: 0,
        right: 0,
        child: ValueListenableBuilder<double>(
          valueListenable: _progress,
          child: widget.bar,
          builder: (context, progress, bar) => IgnorePointer(
            ignoring: progress < 0.5,
            child: Opacity(
              opacity: Motion.standard.transform(progress),
              child: bar,
            ),
          ),
        ),
      ),
    ],
  );
}
