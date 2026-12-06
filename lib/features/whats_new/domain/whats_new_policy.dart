/// Decides when the "What's new" sheet is shown: once for each new minor or
/// major version, never for a patch, and never on a fresh install.
abstract final class WhatsNewPolicy {
  /// What an install that never recorded a version counts as having seen.
  /// Fresh installs record their version at the end of onboarding, so this
  /// only covers people who installed before the sheet existed.
  static const baseline = '1.0.0';

  /// True when [current] is a newer minor or major version than [lastSeen].
  /// `1.2.0` after `1.1.4` is; `1.1.5` after `1.1.0` is not.
  static bool shouldShow({required String current, String? lastSeen}) {
    final now = _minorOf(current);
    final seen = _minorOf(lastSeen ?? baseline);

    return now.$1 > seen.$1 || (now.$1 == seen.$1 && now.$2 > seen.$2);
  }

  static (int, int) _minorOf(String version) {
    final parts = version.split('.').map((p) => int.tryParse(p) ?? 0).toList();

    return (
      parts.isNotEmpty ? parts[0] : 0,
      parts.length > 1 ? parts[1] : 0,
    );
  }
}
