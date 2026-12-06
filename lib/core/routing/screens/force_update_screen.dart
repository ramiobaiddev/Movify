import 'dart:io';

import 'package:flutter/material.dart';
import 'package:movify/core/remote_config/remote_config_service.dart';
import 'package:movify/core/routing/screens/widgets/status_gate_scaffold.dart';
import 'package:url_launcher/url_launcher.dart';

class ForceUpdateScreen extends StatelessWidget {
  const ForceUpdateScreen({super.key});

  Future<void> _openStore() async {
    final url = Platform.isAndroid
        ? 'https://play.google.com/store/apps/details?id=com.rami.movify'
        : 'https://apps.apple.com/app/id123456789';
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) => StreamBuilder<void>(
    stream: RemoteConfigService.instance.changes,
    builder: (context, _) => StatusGateScaffold(
      icon: Icons.rocket_launch_rounded,
      badgeLabel: 'v${RemoteConfigService.instance.minRequiredVersion}',
      title: 'Update Required',
      message:
          'A newer version of Movify is available. Please update to continue enjoying the latest features and fixes.',
      actionLabel: 'Update Now',
      actionIcon: const Icon(Icons.open_in_new_rounded, size: 18),
      onAction: _openStore,
    ),
  );
}
