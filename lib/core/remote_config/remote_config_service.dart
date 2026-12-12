import 'dart:async';

import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:flutter/foundation.dart';
import 'package:movify/core/di/service_locator.dart';
import 'package:movify/core/utils/app_logger.dart';
import 'package:package_info_plus/package_info_plus.dart';

class RemoteConfigService {
  static final RemoteConfigService instance = RemoteConfigService._();
  RemoteConfigService._();

  final FirebaseRemoteConfig _remoteConfig = FirebaseRemoteConfig.instance;
  String _currentAppVersion = '1.0.0';

  Future<void> init() async {
    try {
      final packageInfo = getIt.isRegistered<PackageInfo>()
          ? getIt<PackageInfo>()
          : await PackageInfo.fromPlatform();
      _currentAppVersion = packageInfo.version;

      await _remoteConfig.setConfigSettings(
        RemoteConfigSettings(
          fetchTimeout: const Duration(seconds: 15),
          minimumFetchInterval: kDebugMode
              ? const Duration(seconds: 1)
              : const Duration(hours: 1),
        ),
      );

      // Set default values before fetching from the server
      await _remoteConfig.setDefaults(const {
        'is_maintenance_mode': false,
        'maintenance_message':
            'We are currently undergoing maintenance. Please check back soon.',
        'min_required_version': '1.0.0',
        // App Store link of the iOS app. Empty until it is published.
        'ios_store_url': '',
        // Off until AdMob is confirmed; also the fail-safe if fetch fails.
        'show_ads': false,
        'ad_frequency_clicks': 8,
      });

      // Fetch in the background so offline/slow launches never stall splash.
      unawaited(_fetchInBackground());
      _listenForUpdates();
    } catch (e, st) {
      AppLogger.error('❌ RemoteConfig init failed: $e', e, st);
    }
  }

  /// Emits whenever new values are activated (fetch or real-time update).
  Stream<void> get changes => _changes.stream;
  final _changes = StreamController<void>.broadcast();

  void _listenForUpdates() {
    _remoteConfig.onConfigUpdated.listen(
      (_) async {
        await _remoteConfig.activate();
        _changes.add(null);
      },
      onError: (Object e, StackTrace st) {
        AppLogger.error('RemoteConfig update stream failed: $e', e, st);
      },
    );
  }

  Future<void> _fetchInBackground() async {
    try {
      final activated = await _remoteConfig.fetchAndActivate();
      if (activated) {
        _changes.add(null);
      }
      AppLogger.log('✅ RemoteConfig initialized successfully.');
    } catch (e, st) {
      AppLogger.error('❌ RemoteConfig fetch failed: $e', e, st);
    }
  }

  /// Re-fetches and activates Remote Config values on demand. False when the
  /// server could not be reached, e.g. the phone is offline.
  Future<bool> refresh() async {
    try {
      await _remoteConfig.fetchAndActivate();
      _changes.add(null);

      return true;
    } catch (e, st) {
      AppLogger.error('RemoteConfig refresh failed: $e', e, st);

      return false;
    }
  }

  // Version check logic
  bool get isUpdateRequired {
    final minVersion = minRequiredVersion;
    // Simple semver comparison (assuming format x.y.z)
    final currentParts = _currentAppVersion
        .split('.')
        .map((e) => int.tryParse(e) ?? 0)
        .toList();
    final minParts = minVersion
        .split('.')
        .map((e) => int.tryParse(e) ?? 0)
        .toList();

    for (int i = 0; i < 3; i++) {
      final current = i < currentParts.length ? currentParts[i] : 0;
      final min = i < minParts.length ? minParts[i] : 0;
      if (current < min) {
        return true;
      }
      if (current > min) {
        return false;
      }
    }
    return false;
  }

  // Getters for keys
  String get currentAppVersion => _currentAppVersion;
  String get iosStoreUrl => _remoteConfig.getString('ios_store_url');
  bool get isMaintenanceMode => _remoteConfig.getBool('is_maintenance_mode');
  String get maintenanceMessage =>
      _remoteConfig.getString('maintenance_message');
  String get minRequiredVersion =>
      _remoteConfig.getString('min_required_version');
  bool get showAds => _remoteConfig.getBool('show_ads');
  int get adFrequencyClicks => _remoteConfig.getInt('ad_frequency_clicks');
}
