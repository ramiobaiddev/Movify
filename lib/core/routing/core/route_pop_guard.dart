import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

/// Attaches a [PopEntry] to the active [ModalRoute] so overlays mounted above
/// the [Navigator] (such as `TrailerOverlay`) can temporarily disable route pop
/// gestures (Android predictive back and iOS edge-swipe) while active.
class RoutePopGuard extends NavigatorObserver {
  RoutePopGuard._();

  @visibleForTesting
  RoutePopGuard.test();

  static final RoutePopGuard instance = RoutePopGuard._();

  final _GuardPopEntry _popEntry = _GuardPopEntry();
  ModalRoute<dynamic>? _activeRoute;

  /// When `true`, marks the current [ModalRoute] as non-poppable so its
  /// `popGestureEnabled` becomes `false` and predictive/swipe back gestures do
  /// not pop the route underneath an active overlay.
  void setBlocked({required bool blocked}) {
    _popEntry.canPopNotifier.value = !blocked;
  }

  void _attach(Route<dynamic>? route) {
    if (identical(_activeRoute, route)) {
      return;
    }
    _activeRoute?.unregisterPopEntry(_popEntry);
    if (route is ModalRoute<dynamic>) {
      _activeRoute = route;
      route.registerPopEntry(_popEntry);
    } else {
      _activeRoute = null;
    }
  }

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    _attach(route);
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    _attach(previousRoute);
  }

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    _attach(newRoute);
  }

  @override
  void didRemove(Route<dynamic> route, Route<dynamic>? previousRoute) {
    if (identical(route, _activeRoute)) {
      _attach(previousRoute);
    }
  }
}

class _GuardPopEntry implements PopEntry<Object?> {
  @override
  final ValueNotifier<bool> canPopNotifier = ValueNotifier<bool>(true);

  @override
  void onPopInvoked(bool didPop) {}

  @override
  void onPopInvokedWithResult(bool didPop, Object? result) {}
}
