import 'dart:io';

import 'package:flutter/material.dart';
import 'package:movify/core/remote_config/remote_config_service.dart';
import 'package:movify/core/routing/screens/widgets/poster_wall.dart';
import 'package:movify/core/routing/screens/widgets/status_gate_scaffold.dart';
import 'package:movify/core/routing/screens/widgets/version_diff.dart';
import 'package:movify/l10n/app_localizations.dart';
import 'package:url_launcher/url_launcher.dart';

/// Blocks the app until the user installs the required version.
class ForceUpdateScreen extends StatelessWidget {
  const ForceUpdateScreen({super.key});

  static const _androidStore =
      'https://play.google.com/store/apps/details?id=com.rami.movify';

  // Opens the App Store search for Movify until `ios_store_url` is set.
  static const _iosSearch =
      'itms-apps://search.itunes.apple.com/WebObjects/MZSearch.woa/wa/search'
      '?media=software&term=Movify';

  Future<void> _openStore() async {
    final iosUrl = RemoteConfigService.instance.iosStoreUrl;
    final url = Platform.isAndroid
        ? _androidStore
        : (iosUrl.isEmpty ? _iosSearch : iosUrl);
    await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    // There is nothing behind this screen to go back to.
    return PopScope(
      canPop: false,
      child: StreamBuilder<void>(
        stream: RemoteConfigService.instance.changes,
        builder: (context, _) => StatusGateScaffold(
          background: const PosterWall(),
          pinCopyToBottom: true,
          title: l10n.statusUpdateTitle,
          details: VersionDiff(
            from: RemoteConfigService.instance.currentAppVersion,
            to: RemoteConfigService.instance.minRequiredVersion,
          ),
          message: l10n.statusUpdateMessage,
          actionLabel: l10n.statusUpdateAction,
          onAction: _openStore,
        ),
      ),
    );
  }
}
