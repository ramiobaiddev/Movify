import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:movify/core/routing/route_name.dart';
import 'package:movify/features/home/presentation/widgets/home_top_bar.dart';
import 'package:movify/features/reminders/presentation/cubit/announcements_cubit.dart';
import 'package:movify/features/reminders/presentation/cubit/reminder_cubit.dart';

/// Home top bar whose bell opens Notifications and shows how many things are
/// new: announcements not seen yet plus releases that have arrived.
class NotificationsHomeTopBar extends StatelessWidget {
  const NotificationsHomeTopBar({super.key});

  @override
  Widget build(BuildContext context) {
    final announcements = context.select(
      (AnnouncementsCubit cubit) => cubit.state.unreadCount,
    );
    final releases = context.select(
      (ReminderCubit cubit) => cubit.state.unseenReleases,
    );

    return HomeTopBar(
      unreadCount: announcements + releases,
      onNotificationTap: () => context.pushNamed(RouteName.notifications),
    );
  }
}
