/// Decides when the "What's new" sheet is shown: once for each new minor or
/// major version, never for a patch.
abstract final class WhatsNewPolicy {
  /// What an install that never recorded a version counts as having seen.
  /// A fresh install records its version when onboarding ends, so this only
  /// covers people who installed before the sheet existed.
  static const baseline = '1.0.0';

  /// True when [current] is a newer minor or major version than [lastSeen].
  /// `1.2.0` after `1.1.4` is; `1.1.5` after `1.1.0` is not.
  static bool shouldShow({required String current, String? lastSeen}) {
    final now = _majorMinor(current);
    final seen = _majorMinor(lastSeen ?? baseline);

    return now.$1 > seen.$1 || (now.$1 == seen.$1 && now.$2 > seen.$2);
  }

  static (int, int) _majorMinor(String version) {
    final parts = version.split('.').map((p) => int.tryParse(p) ?? 0).toList();

    return (parts.isNotEmpty ? parts[0] : 0, parts.length > 1 ? parts[1] : 0);
  }
}
