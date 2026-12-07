import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/features/reminders/presentation/core/notification_prompt.dart';
import 'package:movify/features/reminders/presentation/cubit/notification_access_cubit.dart';
import 'package:movify/l10n/app_localizations.dart';

/// "Notifications are off · Turn on" line, shown while the phone blocks
/// notifications so reminders do not look like they work.
class NotificationOffStrip extends StatelessWidget {
  const NotificationOffStrip({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final text = Theme.of(context).textTheme;
    final local = AppLocalizations.of(context)!;

    return BlocBuilder<NotificationAccessCubit, NotificationAccess>(
      builder: (context, state) {
        if (!state.isOff) {
          return const SizedBox.shrink();
        }

        return Padding(
          padding: const EdgeInsets.fromLTRB(Space.lg, 0, Space.lg, Space.sm),
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => promptForNotifications(context, force: true),
            child: Row(
              spacing: Space.sm,
              children: [
                Icon(
                  Icons.notifications_off_rounded,
                  size: 16,
                  color: colors.statusWarning,
                ),
                Expanded(
                  child: Text.rich(
                    TextSpan(
                      style: text.bodySmall?.copyWith(
                        color: colors.textContrast,
                      ),
                      children: [
                        TextSpan(text: '${local.notificationsOff} · '),
                        TextSpan(
                          text: local.turnOn,
                          style: TextStyle(color: colors.primary300),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
