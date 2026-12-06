import 'package:flutter/material.dart';
import 'package:movify/core/remote_config/remote_config_service.dart';
import 'package:movify/core/routing/screens/widgets/offline_shelf.dart';
import 'package:movify/core/routing/screens/widgets/restocking_shelf.dart';
import 'package:movify/core/routing/screens/widgets/status_gate_scaffold.dart';
import 'package:movify/l10n/app_localizations.dart';

/// Blocks the app while it is in maintenance. "Try again" checks the server
/// now; when it cannot be reached the screen says the phone is offline.
class MaintenanceScreen extends StatefulWidget {
  const MaintenanceScreen({super.key});

  @override
  State<MaintenanceScreen> createState() => _MaintenanceScreenState();
}

class _MaintenanceScreenState extends State<MaintenanceScreen> {
  bool _checking = false;
  bool _offline = false;

  Future<void> _tryAgain() async {
    setState(() => _checking = true);
    final reached = await RemoteConfigService.instance.refresh();
    if (!mounted) {
      return;
    }
    setState(() {
      _checking = false;
      _offline = !reached;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return StreamBuilder<void>(
      stream: RemoteConfigService.instance.changes,
      builder: (context, _) {
        final custom = RemoteConfigService.instance.maintenanceMessage;

        return StatusGateScaffold(
          illustration: _offline
              ? const OfflineShelf()
              : const RestockingShelf(),
          centered: true,
          title: _offline
              ? l10n.statusOfflineTitle
              : l10n.statusMaintenanceTitle,
          message: _offline
              ? l10n.statusOfflineMessage
              : (custom.isEmpty ? l10n.statusMaintenanceMessage : custom),
          actionLabel: l10n.statusTryAgain,
          actionLoading: _checking,
          onAction: _tryAgain,
        );
      },
    );
  }
}
