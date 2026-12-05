/// Decides when the Home bell rings: once for every real increase of what is
/// new, never for what was already there.
///
///  - The first load settles quietly, so opening the app with 3 unread does
///    not ring.
///  - A rise rings once. Coming back with the same number does not.
///  - A rise while the app is in the background waits and rings when the app
///    is back, because that is when the bell gets seen.
class BellRingTracker {
  int? _lastCount;
  bool _waiting = false;

  /// Call with every new total. True when the bell should ring now.
  bool update({
    required int count,
    required bool loaded,
    required bool foreground,
  }) {
    if (!loaded) {
      return false;
    }
    final last = _lastCount;
    _lastCount = count;
    if (last == null || count <= last) {
      return false;
    }
    if (!foreground) {
      _waiting = true;

      return false;
    }
    _waiting = false;

    return true;
  }

  /// Call when the app comes back to the foreground. True when a ring was
  /// waiting for it.
  bool resume() {
    final waiting = _waiting;
    _waiting = false;

    return waiting;
  }
}
