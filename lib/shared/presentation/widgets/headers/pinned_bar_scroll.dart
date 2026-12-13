import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/tokens/motion.dart';

/// A [CustomScrollView] with a bar that fades in at the top as the content's
/// own header buttons scroll away, and stays there. The fade follows the
/// scroll position, so it tracks the finger instead of switching on.
///
/// The bar draws its own status-bar inset and is [toolbarHeight] tall below it.
class PinnedBarScroll extends StatefulWidget {
  const PinnedBarScroll({
    super.key,
    required this.slivers,
    required this.bar,
    this.controller,
    this.onRefresh,
  });

  static const double toolbarHeight = kToolbarHeight;

  /// Smoothly scrolls the nearest [PinnedBarScroll] back to offset 0.
  static void scrollToTop(BuildContext context) {
    context
        .dependOnInheritedWidgetOfExactType<_PinnedBarScrollScope>()
        ?.onScrollToTop();
  }

  final List<Widget> slivers;
  final Widget bar;
  final ScrollController? controller;
  final Future<void> Function()? onRefresh;

  @override
  State<PinnedBarScroll> createState() => _PinnedBarScrollState();
}

class _PinnedBarScrollScope extends InheritedWidget {
  const _PinnedBarScrollScope({
    required this.onScrollToTop,
    required super.child,
  });

  final VoidCallback onScrollToTop;

  @override
  bool updateShouldNotify(covariant _PinnedBarScrollScope oldWidget) =>
      onScrollToTop != oldWidget.onScrollToTop;
}

class _PinnedBarScrollState extends State<PinnedBarScroll> {
  late final ScrollController _controller =
      widget.controller ?? ScrollController();
  late final bool _ownsController = widget.controller == null;
  final _progress = ValueNotifier<double>(0);
  late final Animation<double> _barOpacity = Animation.fromValueListenable(
    _progress,
    transformer: Motion.standard.transform,
  );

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

  void _scrollToTop() {
    if (!_controller.hasClients) {
      return;
    }
    if (Motion.reduced(context)) {
      _controller.jumpTo(0);
      return;
    }
    _controller.animateTo(0, duration: Motion.long, curve: Motion.enter);
  }

  @override
  void dispose() {
    _controller.removeListener(_onScroll);
    if (_ownsController) {
      _controller.dispose();
    }
    _progress.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scrollView = CustomScrollView(
      controller: _controller,
      physics: widget.onRefresh == null
          ? null
          : const AlwaysScrollableScrollPhysics(
              parent: BouncingScrollPhysics(),
            ),
      slivers: widget.slivers,
    );

    return _PinnedBarScrollScope(
      onScrollToTop: _scrollToTop,
      child: Stack(
        children: [
          if (widget.onRefresh != null)
            RefreshIndicator(onRefresh: widget.onRefresh!, child: scrollView)
          else
            scrollView,
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: ValueListenableBuilder<double>(
              valueListenable: _progress,
              child: FadeTransition(opacity: _barOpacity, child: widget.bar),
              builder: (context, progress, bar) => IgnorePointer(
                ignoring: progress < 0.5,
                child: ExcludeSemantics(
                  excluding: progress < 0.5,
                  child: bar,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
