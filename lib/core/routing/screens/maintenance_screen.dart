import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:movify/core/remote_config/remote_config_service.dart';
import 'package:movify/core/routing/screens/widgets/status_gate_scaffold.dart';
import 'package:movify/l10n/app_localizations.dart';

class MaintenanceScreen extends StatelessWidget {
  const MaintenanceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return StreamBuilder<void>(
      stream: RemoteConfigService.instance.changes,
      builder: (context, _) => StatusGateScaffold(
        icon: Icons.handyman_rounded,
        badgeLabel: 'Maintenance',
        title: 'Under Maintenance',
        message: RemoteConfigService.instance.maintenanceMessage,
        actionLabel: l10n.close,
        actionIcon: const Icon(Icons.close_rounded, size: 18),
        tonalAction: true,
        onAction: SystemNavigator.pop,
      ),
    );
  }
}
