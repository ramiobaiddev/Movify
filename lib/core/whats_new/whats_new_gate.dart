import 'package:movify/core/di/service_locator.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Tracks which app version's "What's new" sheet the user has already seen.
class WhatsNewGate {
  const WhatsNewGate._();

  static const String _lastSeenVersionKey = 'whats_new_last_seen_version';

  static bool shouldShow({
    SharedPreferences? prefs,
    PackageInfo? packageInfo,
  }) {
    final storage = prefs ?? getIt<SharedPreferences>();
    final info = packageInfo ?? getIt<PackageInfo>();
    final lastSeen = storage.getString(_lastSeenVersionKey);
    return lastSeen != info.version;
  }

  static Future<void> markSeen({
    SharedPreferences? prefs,
    PackageInfo? packageInfo,
  }) async {
    final storage = prefs ?? getIt<SharedPreferences>();
    final info = packageInfo ?? getIt<PackageInfo>();
    await storage.setString(_lastSeenVersionKey, info.version);
  }
}
