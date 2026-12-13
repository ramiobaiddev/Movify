import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/core/remote_config/remote_config_service.dart';
import 'package:movify/core/routing/screens/widgets/maintenance_copy.dart';
import 'package:movify/core/routing/screens/widgets/offline_shelf_illustration.dart';
import 'package:movify/l10n/app_localizations.dart';

class MaintenanceScreen extends StatefulWidget {
  const MaintenanceScreen({super.key});

  @override
  State<MaintenanceScreen> createState() => _MaintenanceScreenState();
}

class _MaintenanceScreenState extends State<MaintenanceScreen> {
  bool _isRefreshing = false;

  /// Set when "Try again" could not reach the server.
  bool _offline = false;

  Future<void> _tryAgain() async {
    if (_isRefreshing) {
      return;
    }
    setState(() => _isRefreshing = true);
    final reached = await RemoteConfigService.instance.refresh();
    if (mounted) {
      setState(() {
        _isRefreshing = false;
        _offline = !reached;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final local = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: context.colors.surfacePrimary,
      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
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
                  children: [
                    Expanded(
                      child: AnimatedSwitcher(
                        duration: Motion.resolve(context, Motion.short),
                        switchInCurve: Motion.enter,
                        switchOutCurve: Motion.exit,
                        child: _offline
                            ? MaintenanceCopy(
                                key: const ValueKey('offline'),
                                title: local.maintenanceOfflineTitle,
                                message: local.maintenanceOfflineBody,
                                illustration: const OfflineShelfIllustration(),
                              )
                            : MaintenanceCopy(
                                key: const ValueKey('maintenance'),
                                title: local.maintenanceTitle,
                                message: message,
                              ),
                      ),
                    ),
                    const SizedBox(height: Space.xl),
                    Entrance(
                      index: 3,
                      child: Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: AppButton(
                          label: local.tryAgain,
                          loading: _isRefreshing,
                          onPressed: _tryAgain,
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
    );
  }
}
