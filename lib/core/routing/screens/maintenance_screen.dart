import 'package:flutter/material.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/core/remote_config/remote_config_service.dart';
import 'package:movify/core/routing/screens/widgets/restocking_shelf_illustration.dart';
import 'package:movify/l10n/app_localizations.dart';

class MaintenanceScreen extends StatefulWidget {
  const MaintenanceScreen({super.key});

  @override
  State<MaintenanceScreen> createState() => _MaintenanceScreenState();
}

class _MaintenanceScreenState extends State<MaintenanceScreen> {
  bool _isRefreshing = false;

  Future<void> _tryAgain() async {
    if (_isRefreshing) {
      return;
    }
    setState(() => _isRefreshing = true);
    await RemoteConfigService.instance.refresh();
    if (mounted) {
      setState(() => _isRefreshing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textTheme = Theme.of(context).textTheme;
    final local = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: colors.surfacePrimary,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: Space.xl,
              vertical: Space.x2xl,
            ),
            child: StreamBuilder<void>(
              stream: RemoteConfigService.instance.changes,
              builder: (context, _) {
                final remoteMessage = RemoteConfigService
                    .instance
                    .maintenanceMessage
                    .trim();
                final message =
                    remoteMessage.isEmpty ||
                        remoteMessage ==
                            'We are currently undergoing maintenance. Please check back soon.'
                    ? local.maintenanceDefaultBody
                    : remoteMessage;
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Entrance(
                      child: Center(child: RestockingShelfIllustration()),
                    ),
                    const Spacer(flex: 2),
                    Entrance(
                      index: 1,
                      child: Text(
                        local.maintenanceTitle,
                        style: textTheme.headlineLarge?.copyWith(
                          color: colors.textPrimary,
                        ),
                      ),
                    ),
                    const SizedBox(height: Space.lg),
                    Entrance(
                      index: 2,
                      child: Text(
                        message,
                        style: textTheme.bodyMedium?.copyWith(
                          color: colors.textContrast,
                        ),
                      ),
                    ),
                    const SizedBox(height: Space.x5xl),
                    Entrance(
                      index: 3,
                      child: AppButton(
                        label: local.tryAgain,
                        loading: _isRefreshing,
                        onPressed: _tryAgain,
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
