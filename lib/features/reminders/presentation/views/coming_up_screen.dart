import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/core/routing/route_name.dart';
import 'package:movify/features/reminders/domain/entities/reminder.dart';
import 'package:movify/features/reminders/presentation/core/coming_up_groups.dart';
import 'package:movify/features/reminders/presentation/core/reminder_links.dart';
import 'package:movify/features/reminders/presentation/cubit/reminder_cubit.dart';
import 'package:movify/features/reminders/presentation/cubit/reminder_state.dart';
import 'package:movify/features/reminders/presentation/widgets/already_out_section.dart';
import 'package:movify/features/reminders/presentation/widgets/coming_up_empty.dart';
import 'package:movify/features/reminders/presentation/widgets/coming_up_section.dart';
import 'package:movify/features/reminders/presentation/widgets/notification_off_strip.dart';
import 'package:movify/features/see_all/presentation/widgets/top_bar/see_all_top_bar.dart';
import 'package:movify/l10n/app_localizations.dart';

/// Coming up for you (Figma "Coming up v2"): upcoming reminders under date
/// headers, episodes of one series folded together, and what is already out
/// collapsed at the bottom. Swipe a row to remove it. Needs the app-wide
/// [ReminderCubit].
class ComingUpScreen extends StatelessWidget {
  const ComingUpScreen({super.key});

  void _remove(BuildContext context, Reminder reminder) {
    final cubit = context.read<ReminderCubit>();
    final local = AppLocalizations.of(context)!;
    final textTheme = Theme.of(context).textTheme;
    cubit.remove(reminder.key);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          backgroundColor: context.colors.surfaceBottomSheet,
          content: Text(local.reminderRemoved, style: textTheme.labelLarge),
          action: SnackBarAction(
            label: local.undo,
            onPressed: () => cubit.save(reminder),
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();

    return Scaffold(
      backgroundColor: context.colors.surfacePrimary,
      body: SafeArea(
        child: BlocBuilder<ReminderCubit, ReminderState>(
          builder: (context, state) {
            final sections = groupComingUp(
              state.reminders.where((r) => !r.isOut(now)).toList(),
              now,
            );
            final out = state.reminders.where((r) => r.isOut(now)).toList()
              ..sort((a, b) => b.releaseDate.compareTo(a.releaseDate));

            return RefreshIndicator(
              onRefresh: context.read<ReminderCubit>().refreshFavorites,
              child: CustomScrollView(
                physics: const AlwaysScrollableScrollPhysics(
                  parent: BouncingScrollPhysics(),
                ),
                slivers: [
                  SliverToBoxAdapter(
                    child: SeeAllTopBar(
                      title: AppLocalizations.of(context)!.comingUpForYou,
                      showResetButton: false,
                      trailing: IconButton(
                        tooltip: AppLocalizations.of(
                          context,
                        )!.notificationSettings,
                        onPressed: () =>
                            context.pushNamed(RouteName.notificationsSettings),
                        icon: Icon(
                          Icons.settings_outlined,
                          color: context.colors.iconPrimary,
                        ),
                      ),
                    ),
                  ),
                  if (state.reminders.isNotEmpty)
                    const SliverToBoxAdapter(child: NotificationOffStrip()),
                  if (state.reminders.isEmpty)
                    const SliverFillRemaining(
                      hasScrollBody: false,
                      child: ComingUpEmpty(),
                    )
                  else
                    SliverPadding(
                      padding: const EdgeInsets.all(Space.lg),
                      sliver: SliverList.list(
                        children: [
                          for (final section in sections)
                            ComingUpSectionView(
                              key: ValueKey(section.bucket),
                              section: section,
                              prefs: state.prefs,
                              now: now,
                              onOpen: context.openReminder,
                              onRemove: (r) => _remove(context, r),
                            ),
                          if (out.isNotEmpty)
                            AlreadyOutSection(
                              reminders: out,
                              prefs: state.prefs,
                              now: now,
                              onOpen: context.openReminder,
                              onRemove: (r) => _remove(context, r),
                            ),
                        ],
                      ),
                    ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
