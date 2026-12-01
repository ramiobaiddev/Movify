import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:movify/core/routing/route_name.dart';
import 'package:movify/features/home/presentation/widgets/home_top_bar.dart';
import 'package:movify/features/reminders/presentation/cubit/announcements_cubit.dart';
import 'package:movify/features/reminders/presentation/cubit/announcements_state.dart';

/// Home top bar whose bell opens Notifications and shows a dot while there
/// are announcements the user has not seen.
class NotificationsHomeTopBar extends StatelessWidget {
  const NotificationsHomeTopBar({super.key});

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<AnnouncementsCubit, AnnouncementsState>(
        buildWhen: (previous, current) =>
            previous.hasUnread != current.hasUnread,
        builder: (context, state) => HomeTopBar(
          hasUnreadNotifications: state.hasUnread,
          onNotificationTap: () => context.pushNamed(RouteName.notifications),
        ),
      );
}
