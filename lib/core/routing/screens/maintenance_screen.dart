import 'package:flutter/material.dart';
import 'package:movify/core/remote_config/remote_config_service.dart';
import 'package:movify/core/routing/screens/widgets/maintenance_copy.dart';
import 'package:movify/core/routing/screens/widgets/offline_shelf_illustration.dart';

class MaintenanceScreen extends StatefulWidget {
  const MaintenanceScreen({super.key});

  @override
  State<MaintenanceScreen> createState() => _MaintenanceScreenState();
}

class _MaintenanceScreenState extends State<MaintenanceScreen> {
  static const Color _surfacePrimary = Color(0xFF1F1D2B);
  static const Color _primaryDefault = Color(0xFF2563EB);

  bool _isRefreshing = false;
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
    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: _surfacePrimary,
        body: SafeArea(
          child: Align(
            alignment: Alignment.topCenter,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
              child: StreamBuilder<void>(
                stream: RemoteConfigService.instance.changes,
                builder: (context, _) {
                  final remoteMessage =
                      RemoteConfigService.instance.maintenanceMessage.trim();
                  final message = remoteMessage.isEmpty
                      ? 'We are currently undergoing maintenance. Please check back soon.'
                      : remoteMessage;

                  return Column(
                    children: [
                      _offline
                          ? const MaintenanceCopy(
                              title: 'No Internet Connection',
                              message:
                                  'We could not reach the server. Check your connection and try again.',
                              illustration: OfflineShelfIllustration(),
                            )
                          : MaintenanceCopy(
                              title: 'Under Maintenance',
                              message: message,
                            ),
                      const SizedBox(height: 20),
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
                          onPressed: _isRefreshing ? null : _tryAgain,
                          child: _isRefreshing
                              ? const SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: Colors.white,
                                  ),
                                )
                              : const Text(
                                  'Try again',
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
    );
  }
}
