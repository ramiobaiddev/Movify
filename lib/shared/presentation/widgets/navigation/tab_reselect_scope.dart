import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/tokens/motion.dart';

/// Broadcasts re-taps of the currently active bottom-navigation branch so its
/// root scroll view can scroll back to the top.
class TabReselectController {
  final Map<int, _BranchNotifier> _channels = {};

  /// Returns a [Listenable] that fires whenever [branchIndex] is re-selected.
  Listenable forBranch(int branchIndex) =>
      _channels.putIfAbsent(branchIndex, _BranchNotifier.new);

  /// Notifies listeners registered for [branchIndex].
  void notify(int branchIndex) => _channels[branchIndex]?.trigger();

  void dispose() {
    for (final channel in _channels.values) {
      channel.dispose();
    }
    _channels.clear();
  }
}

class _BranchNotifier extends ChangeNotifier {
  void trigger() => notifyListeners();
}

/// Provides [TabReselectController] to bottom-navigation branch roots.
class TabReselectScope extends InheritedWidget {
  const TabReselectScope({
    super.key,
    required this.controller,
    required super.child,
  });

  final TabReselectController controller;

  static TabReselectController? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<TabReselectScope>()?.controller;

  @override
  bool updateShouldNotify(TabReselectScope oldWidget) =>
      oldWidget.controller != controller;
}

/// Provides a [PrimaryScrollController] to [child] and animates all attached
/// vertical scroll positions back to `0` when [branchIndex] is re-tapped.
class ScrollToTopOnTabReselect extends StatefulWidget {
  const ScrollToTopOnTabReselect({
    super.key,
    required this.branchIndex,
    required this.child,
  });

  final int branchIndex;
  final Widget child;

  @override
  State<ScrollToTopOnTabReselect> createState() =>
      _ScrollToTopOnTabReselectState();
}

class _ScrollToTopOnTabReselectState extends State<ScrollToTopOnTabReselect> {
  final ScrollController _controller = ScrollController();
  Listenable? _channel;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final next = TabReselectScope.maybeOf(
      context,
    )?.forBranch(widget.branchIndex);
    if (next == _channel) {
      return;
    }
    _channel?.removeListener(_scrollToTop);
    _channel = next;
    _channel?.addListener(_scrollToTop);
  }

  void _scrollToTop() {
    if (!mounted) {
      return;
    }
    for (final position in _controller.positions) {
      if (position.pixels > 0) {
        position.animateTo(
          0,
          duration: Motion.resolve(context, Motion.medium),
          curve: Motion.enter,
        );
      }
    }
  }

  @override
  void dispose() {
    _channel?.removeListener(_scrollToTop);
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) =>
      PrimaryScrollController(controller: _controller, child: widget.child);
}
