import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/features/reminders/presentation/cubit/announcements_cubit.dart';
import 'package:movify/features/reminders/presentation/cubit/reminder_cubit.dart';
import 'package:movify/features/reminders/presentation/widgets/announcements_tab.dart';
import 'package:movify/features/reminders/presentation/widgets/releases_tab.dart';
import 'package:movify/features/see_all/presentation/widgets/filter_bar/pill_item.dart';
import 'package:movify/features/see_all/presentation/widgets/top_bar/see_all_top_bar.dart';
import 'package:movify/l10n/app_localizations.dart';

/// Notifications (Figma 769:5220): Announcements from the team and Releases
/// the user asked about. Needs the app-wide cubits for both.
///
/// Opens on Releases when only those have something new. The tab that is not
/// showing carries a number for what is waiting in it.
class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  late bool _announcements;

  @override
  void initState() {
    super.initState();
    final announcements = context.read<AnnouncementsCubit>();
    final releasesWaiting = context.read<ReminderCubit>().state.unseenReleases;
    _announcements =
        announcements.state.unreadCount > 0 || releasesWaiting == 0;
    // A push may have arrived while the app was open.
    announcements.load();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final local = AppLocalizations.of(context)!;
    final unreadAnnouncements = context.select<AnnouncementsCubit, int>(
      (cubit) => cubit.state.unreadCount,
    );
    final unseenReleases = context.select<ReminderCubit, int>(
      (cubit) => cubit.state.unseenReleases,
    );

    return Scaffold(
      backgroundColor: colors.surfacePrimary,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: Space.lg),
              child: SeeAllTopBar(
                title: local.notifications,
                showResetButton: false,
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: Space.lg,
                vertical: Space.sm,
              ),
              child: Container(
                padding: const EdgeInsets.all(Space.xsm),
                decoration: BoxDecoration(
                  color: colors.surfaceContainerTonal,
                  borderRadius: BorderRadius.circular(Radii.full),
                  border: Border.all(
                    color: colors.surfaceDivider.withValues(alpha: 0.6),
                  ),
                ),
                child: Row(
                  spacing: Space.xsm,
                  children: [
                    Expanded(
                      child: PillItem(
                        title: local.announcements,
                        isSelected: _announcements,
                        badgeCount: _announcements ? 0 : unreadAnnouncements,
                        onTap: () => setState(() => _announcements = true),
                      ),
                    ),
                    Expanded(
                      child: PillItem(
                        title: local.releases,
                        isSelected: !_announcements,
                        badgeCount: _announcements ? unseenReleases : 0,
                        onTap: () => setState(() => _announcements = false),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: AnimatedSwitcher(
                duration: Motion.resolve(context, Motion.short),
                switchInCurve: Motion.enter,
                switchOutCurve: Motion.exit,
                child: _announcements
                    ? const AnnouncementsTab(key: ValueKey('announcements'))
                    : const ReleasesTab(key: ValueKey('releases')),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
