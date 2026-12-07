import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/features/reminders/presentation/cubit/reminder_cubit.dart';
import 'package:movify/features/reminders/presentation/cubit/reminder_state.dart';
import 'package:movify/features/reminders/presentation/widgets/notification_permission_banner.dart';
import 'package:movify/features/reminders/presentation/widgets/notification_toggle_tile.dart';
import 'package:movify/features/reminders/presentation/widgets/remind_time_tile.dart';
import 'package:movify/features/reminders/presentation/widgets/remind_when_card.dart';
import 'package:movify/features/see_all/presentation/widgets/top_bar/see_all_top_bar.dart';
import 'package:movify/l10n/app_localizations.dart';

/// Notification settings (Figma "Notifications settings"). Needs the app-wide
/// [ReminderCubit].
class NotificationsSettingsScreen extends StatelessWidget {
  const NotificationsSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: context.colors.surfacePrimary,
    body: SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: Space.lg),
        child: BlocBuilder<ReminderCubit, ReminderState>(
          builder: (context, state) {
            final cubit = context.read<ReminderCubit>();
            final prefs = state.prefs;
            final local = AppLocalizations.of(context)!;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SeeAllTopBar(
                  title: AppLocalizations.of(context)!.notifications,
                  showResetButton: false,
                ),
                const NotificationPermissionBanner(),
                NotificationToggleTile(
                  icon: Icons.campaign_outlined,
                  title: local.announcements,
                  subtitle: local.announcementsDescription,
                  value: prefs.announcementsEnabled,
                  onChanged: (value) => cubit.savePrefs(
                    prefs.copyWith(announcementsEnabled: value),
                  ),
                ),
                const SizedBox(height: Space.lg),
                NotificationToggleTile(
                  icon: Icons.notifications_none_rounded,
                  title: local.reminders,
                  subtitle: local.remindersDescription,
                  value: prefs.remindersEnabled,
                  onChanged: (value) =>
                      cubit.savePrefs(prefs.copyWith(remindersEnabled: value)),
                ),
                const SizedBox(height: Space.lg),
                NotificationToggleTile(
                  icon: Icons.favorite_border_rounded,
                  title: local.favoritedTitles,
                  subtitle: local.favoritesDescription,
                  value: prefs.favoritesEnabled,
                  onChanged: (value) =>
                      cubit.savePrefs(prefs.copyWith(favoritesEnabled: value)),
                ),
                const SizedBox(height: Space.lg),
                // Timing only matters while reminders are on.
                Opacity(
                  opacity: prefs.remindersEnabled ? 1 : 0.4,
                  child: IgnorePointer(
                    ignoring: !prefs.remindersEnabled,
                    child: Column(
                      children: [
                        RemindWhenCard(
                          selected: prefs.remindWhen,
                          onChanged: (when) =>
                              cubit.savePrefs(prefs.copyWith(remindWhen: when)),
                        ),
                        const SizedBox(height: Space.md),
                        RemindTimeTile(
                          time: TimeOfDay(hour: prefs.hour, minute: prefs.minute),
                          onChanged: (time) => cubit.savePrefs(
                            prefs.copyWith(hour: time.hour, minute: time.minute),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: Space.lg),
              ],
            );
          },
        ),
      ),
    ),
  );
}
