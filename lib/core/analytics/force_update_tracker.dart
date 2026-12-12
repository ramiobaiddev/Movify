import 'package:movify/core/analytics/app_analytics.dart';
import 'package:movify/core/di/service_locator.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Tracks the forced-update funnel from prompt impression to app update.
class ForceUpdateTracker {
  const ForceUpdateTracker._();

  static const String _pendingFromVersionKey =
      'force_update_pending_from_version';

  static Future<void> markPromptShown({
    required String currentVersion,
    required String requiredVersion,
    SharedPreferences? prefs,
    AppAnalytics? analytics,
  }) async {
    final storage = prefs ?? getIt<SharedPreferences>();
    final tracker = analytics ?? getIt<AppAnalytics>();
    await storage.setString(_pendingFromVersionKey, currentVersion);
    await tracker.logForceUpdateShown(
      currentVersion: currentVersion,
      requiredVersion: requiredVersion,
    );
  }

  static Future<void> logButtonClicked({
    required String currentVersion,
    required String requiredVersion,
    AppAnalytics? analytics,
  }) async {
    final tracker = analytics ?? getIt<AppAnalytics>();
    await tracker.logForceUpdateClicked(
      currentVersion: currentVersion,
      requiredVersion: requiredVersion,
    );
  }

  static Future<void> checkAndLogCompleted({
    required String currentVersion,
    required bool isUpdateRequired,
    SharedPreferences? prefs,
    AppAnalytics? analytics,
  }) async {
    if (isUpdateRequired) {
      return;
    }
    final storage = prefs ?? getIt<SharedPreferences>();
    final fromVersion = storage.getString(_pendingFromVersionKey);
    if (fromVersion == null || fromVersion == currentVersion) {
      return;
    }
    await storage.remove(_pendingFromVersionKey);
    final tracker = analytics ?? getIt<AppAnalytics>();
    await tracker.logForceUpdateCompleted(
      fromVersion: fromVersion,
      toVersion: currentVersion,
    );
  }
}
