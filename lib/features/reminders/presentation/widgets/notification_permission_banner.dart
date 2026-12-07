import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/core/di/service_locator.dart';
import 'package:movify/core/notification/settings/presentation/notification_settings/notification_settings_cubit.dart';
import 'package:movify/l10n/app_localizations.dart';

/// "Notifications are blocked" card. Shows only while the phone's permission
/// is off, checks again when the user comes back from phone settings, and can
/// be dismissed.
class NotificationPermissionBanner extends StatelessWidget {
  const NotificationPermissionBanner({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => getIt<NotificationSettingsCubit>()..checkStatus(),
    child: const _Banner(),
  );
}

class _Banner extends StatefulWidget {
  const _Banner();

  @override
  State<_Banner> createState() => _BannerState();
}

class _BannerState extends State<_Banner> with WidgetsBindingObserver {
  bool _dismissed = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      context.read<NotificationSettingsCubit>().checkStatus();
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final text = Theme.of(context).textTheme;
    final local = AppLocalizations.of(context)!;

    return BlocBuilder<NotificationSettingsCubit, NotificationSettingsState>(
      builder: (context, state) {
        final blocked = state is NotificationSettingsLoaded && !state.isEnabled;
        if (!blocked || _dismissed) {
          return const SizedBox.shrink();
        }

        return Padding(
          padding: const EdgeInsets.only(bottom: Space.lg),
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: colors.surfaceBottomSheet,
              borderRadius: BorderRadius.circular(Radii.sm),
            ),
            child: Padding(
              padding: const EdgeInsets.all(Space.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.warning_amber_rounded,
                        color: colors.statusWarning,
                      ),
                      const SizedBox(width: Space.sm),
                      Expanded(
                        child: Text(
                          local.notificationsBlocked,
                          style: text.titleSmall,
                        ),
                      ),
                      IconButton(
                        tooltip: local.dismiss,
                        visualDensity: VisualDensity.compact,
                        icon: Icon(
                          Icons.close_rounded,
                          size: 16,
                          color: colors.iconSecondary,
                        ),
                        onPressed: () => setState(() => _dismissed = true),
                      ),
                    ],
                  ),
                  const SizedBox(height: Space.sm),
                  Text(
                    local.notificationsBlockedDescription,
                    style: text.bodySmall?.copyWith(color: colors.textContrast),
                  ),
                  const SizedBox(height: Space.lg),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: () => context
                          .read<NotificationSettingsCubit>()
                          .toggleNotification(true),
                      child: Text(local.openPhoneSettings),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
