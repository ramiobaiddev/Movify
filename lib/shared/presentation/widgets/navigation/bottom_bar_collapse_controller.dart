import 'package:flutter/widgets.dart';

/// Whether the bottom bar is collapsed to its compact shape. It is wide at
/// rest and collapses while the user scrolls down a list.
///
///  - Scrolling down by [collapseAfter] collapses it; scrolling back up by
///    [expandAfter], or reaching the top, expands it again. The two
///    distances differ so a small wobble does not make it flicker.
///  - Only vertical scrolling counts, so sideways rows do not shrink it.
///  - Lists too short to really scroll, and the bounce past the bottom,
///    are ignored.
class BottomBarCollapseController extends ValueNotifier<bool> {
  BottomBarCollapseController() : super(false);

  /// Downward distance, in logical pixels, that collapses the bar.
  static const collapseAfter = 24.0;

  /// Upward distance, in logical pixels, that expands it again.
  static const expandAfter = 8.0;

  double _down = 0;
  double _up = 0;

  /// True while the bar is collapsed.
  bool get collapsed => value;

  /// Feed one scroll movement: the list's [pixels] offset, how far it just
  /// moved ([delta], positive when going down) and its [maxExtent].
  void scrolled({
    required double pixels,
    required double delta,
    required double maxExtent,
  }) {
    if (pixels <= 0) {
      expand();

      return;
    }
    if (maxExtent < collapseAfter * 2 || pixels > maxExtent) {
      return;
    }
    if (delta > 0) {
      _down += delta;
      _up = 0;
      if (_down >= collapseAfter) {
        value = true;
      }
    } else if (delta < 0) {
      _up -= delta;
      _down = 0;
      if (_up >= expandAfter) {
        value = false;
      }
    }
  }

  /// Back to the wide shape, e.g. when the user changes tab.
  void expand() {
    _down = 0;
    _up = 0;
    value = false;
  }

  /// For a `NotificationListener<ScrollNotification>` around the tabs.
  bool onNotification(ScrollNotification notification) {
    final delta = notification.metrics.axis == Axis.vertical
        ? (notification is ScrollUpdateNotification
              ? notification.scrollDelta
              : null)
        : null;
    if (delta != null) {
      scrolled(
        pixels: notification.metrics.pixels,
        delta: delta,
        maxExtent: notification.metrics.maxScrollExtent,
      );
    }

    return false;
  }
}
