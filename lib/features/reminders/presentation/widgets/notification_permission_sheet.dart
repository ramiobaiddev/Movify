import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/features/reminders/presentation/cubit/notification_access_cubit.dart';
import 'package:movify/l10n/app_localizations.dart';

/// Bottom sheet that explains what reminders need and asks to turn
/// notifications on. Use [promptForNotifications] rather than showing it
/// directly.
class NotificationPermissionSheet extends StatelessWidget {
  const NotificationPermissionSheet({super.key, required this.access});

  final NotificationAccessCubit access;

  static Future<void> show(
    BuildContext context,
    NotificationAccessCubit access,
  ) => showModalBottomSheet<void>(
    context: context,
    useRootNavigator: true,
    backgroundColor: context.colors.surfaceBottomSheet,
    barrierColor: Colors.black.withValues(alpha: 0.65),
    constraints: BoxConstraints(maxWidth: MediaQuery.widthOf(context)),
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(36)),
    ),
    builder: (_) => NotificationPermissionSheet(access: access),
  );

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final text = Theme.of(context).textTheme;
    final local = AppLocalizations.of(context)!;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(Space.lg, Space.xl, Space.lg, Space.lg),
        child: BlocConsumer<NotificationAccessCubit, NotificationAccess>(
          bloc: access,
          listenWhen: (_, current) => current.granted ?? false,
          listener: (context, _) => Navigator.of(context).pop(),
          builder: (context, state) => Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DecoratedBox(
                decoration: BoxDecoration(
                  color: colors.primary300.withValues(alpha: 0.16),
                  shape: BoxShape.circle,
                ),
                child: SizedBox.square(
                  dimension: 56,
                  child: Icon(
                    Icons.notifications_active_rounded,
                    color: colors.primary300,
                  ),
                ),
              ),
              const SizedBox(height: Space.md),
              Text(
                local.getRemindedWhenReleased,
                style: text.titleMedium?.copyWith(color: colors.textPrimary),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: Space.xsm),
              Text(
                local.notificationPermissionDescription,
                style: text.bodySmall?.copyWith(color: colors.textContrast),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: Space.xl),
              AppButton(
                label: state.permanentlyDenied
                    ? local.openSettings
                    : local.allowNotifications,
                onPressed: access.allow,
              ),
              const SizedBox(height: Space.sm),
              AppButton(
                label: local.notNow,
                tonal: true,
                onPressed: () => Navigator.of(context).pop(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
