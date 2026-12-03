import 'package:flutter/material.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/features/reminders/presentation/widgets/announcements_tab.dart';
import 'package:movify/features/reminders/presentation/widgets/releases_tab.dart';
import 'package:movify/features/see_all/presentation/widgets/filter_bar/pill_item.dart';
import 'package:movify/features/see_all/presentation/widgets/top_bar/see_all_top_bar.dart';
import 'package:movify/l10n/app_localizations.dart';

/// Notifications (Figma 769:5220): Announcements from the team and Releases
/// the user asked about. Needs the app-wide cubits for both.
class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  bool _announcements = true;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Scaffold(
      backgroundColor: colors.surfacePrimary,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: Space.lg),
              child: SeeAllTopBar(
                title: AppLocalizations.of(context)!.notifications,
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
                        title: AppLocalizations.of(context)!.announcements,
                        isSelected: _announcements,
                        onTap: () => setState(() => _announcements = true),
                      ),
                    ),
                    Expanded(
                      child: PillItem(
                        title: AppLocalizations.of(context)!.releases,
                        isSelected: !_announcements,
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
