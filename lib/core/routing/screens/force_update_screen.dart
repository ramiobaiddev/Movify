import 'dart:io';

import 'package:flutter/material.dart';
import 'package:movify/core/remote_config/remote_config_service.dart';
import 'package:movify/core/routing/screens/widgets/poster_wall_background.dart';
import 'package:movify/core/routing/screens/widgets/version_diff_pills.dart';
import 'package:url_launcher/url_launcher.dart';

class ForceUpdateScreen extends StatelessWidget {
  const ForceUpdateScreen({super.key});

  static const Color _surfacePrimary = Color(0xFF1F1D2B);
  static const Color _primaryDefault = Color(0xFF2563EB);

  static const String _androidStoreUrl =
      'https://play.google.com/store/apps/details?id=com.rami.movify';
  static const String _iosSearchUrl =
      'itms-apps://search.itunes.apple.com/WebObjects/MZSearch.woa/wa/search'
      '?media=software&term=Movify';

  static String _storeUrl() {
    if (!Platform.isIOS) {
      return _androidStoreUrl;
    }
    final url = RemoteConfigService.instance.iosStoreUrl;
    return url.isEmpty ? _iosSearchUrl : url;
  }

  Future<void> _openStore() async {
    final uri = Uri.parse(_storeUrl());
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final side = MediaQuery.widthOf(context) >= 600 ? 64.0 : 20.0;

    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: _surfacePrimary,
        body: Stack(
          fit: StackFit.expand,
          children: [
            const PosterWallBackground(),
            SafeArea(
              child: Align(
                alignment: AlignmentDirectional.bottomStart,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: side, vertical: 24),
                  child: SingleChildScrollView(
                    reverse: true,
                    child: StreamBuilder<void>(
                      stream: RemoteConfigService.instance.changes,
                      builder: (context, _) {
                        final remoteConfig = RemoteConfigService.instance;

                        return Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Update Required',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 30,
                                fontWeight: FontWeight.w700,
                                height: 1.2,
                              ),
                            ),
                            const SizedBox(height: 16),
                            VersionDiffPills(
                              currentVersion: remoteConfig.currentAppVersion,
                              requiredVersion: remoteConfig.minRequiredVersion,
                            ),
                            const SizedBox(height: 20),
                            const Text(
                              'A new version of Movify is available with major improvements and fixes. Please update to continue.',
                              style: TextStyle(
                                color: Color(0xFFEBEBEF),
                                fontSize: 15,
                                height: 1.45,
                              ),
                            ),
                            const SizedBox(height: 32),
                            SizedBox(
                              width: double.infinity,
                              height: 52,
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: _primaryDefault,
                                  foregroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(999),
                                  ),
                                ),
                                onPressed: _openStore,
                                child: const Text(
                                  'Update Now',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
