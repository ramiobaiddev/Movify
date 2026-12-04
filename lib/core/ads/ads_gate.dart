import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:movify/core/ads/consent_manager.dart';
import 'package:movify/core/remote_config/remote_config_service.dart';

/// The single switch for ads: Remote Config key `show_ads`.
/// While it is false nothing ads-related runs, including the consent form.
class AdsGate {
  const AdsGate._();

  static bool _started = false;

  static bool get enabled => RemoteConfigService.instance.showAds;

  /// Gathers consent and starts the SDK once, only when ads are enabled.
  static Future<void> start() async {
    if (!enabled || _started) {
      return;
    }
    _started = true;
    await ConsentManager.initialize(
      onConsentGathered: () async {
        if (await ConsentManager.canRequestAds()) {
          await MobileAds.instance.initialize();
        }
      },
    );
  }
}
