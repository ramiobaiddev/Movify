import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/core/routing/route_name.dart';
import 'package:movify/features/home/presentation/widgets/home_top_bar.dart';
import 'package:movify/features/reminders/presentation/core/bell_ring_tracker.dart';
import 'package:movify/features/reminders/presentation/cubit/announcements_cubit.dart';
import 'package:movify/features/reminders/presentation/cubit/announcements_state.dart';
import 'package:movify/features/reminders/presentation/cubit/reminder_cubit.dart';
import 'package:movify/features/reminders/presentation/cubit/reminder_state.dart';

/// Home top bar whose bell opens Notifications and shows how many things are
/// new: announcements not seen yet plus releases that have arrived. The bell
/// rings when that number goes up (see [BellRingTracker]).
class NotificationsHomeTopBar extends StatefulWidget {
  const NotificationsHomeTopBar({super.key});

  @override
  State<NotificationsHomeTopBar> createState() =>
      _NotificationsHomeTopBarState();
}

class _NotificationsHomeTopBarState extends State<NotificationsHomeTopBar>
    with WidgetsBindingObserver {
  final _tracker = BellRingTracker();
  bool _foreground = true;
  int _ringTick = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    // Both lists may have loaded before this bar was built: take the count
    // now, so that only later rises ring.
    _check();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _foreground = state == AppLifecycleState.resumed;
    if (_foreground && _tracker.resume()) {
      setState(() => _ringTick++);
    }
  }

  void _check() {
    final announcements = context.read<AnnouncementsCubit>().state;
    final reminders = context.read<ReminderCubit>().state;
    final shouldRing = _tracker.update(
      count: announcements.unreadCount + reminders.unseenReleases,
      loaded:
          announcements.status != AnnouncementsStatus.loading &&
          !reminders.isLoading,
      foreground: _foreground,
    );
    if (shouldRing) {
      setState(() => _ringTick++);
    }
  }

  @override
  Widget build(BuildContext context) {
    final announcements = context.select<AnnouncementsCubit, int>(
      (cubit) => cubit.state.unreadCount,
    );
    final releases = context.select<ReminderCubit, int>(
      (cubit) => cubit.state.unseenReleases,
    );

    return MultiBlocListener(
      listeners: [
        BlocListener<AnnouncementsCubit, AnnouncementsState>(
          listener: (context, state) => _check(),
        ),
        BlocListener<ReminderCubit, ReminderState>(
          listener: (context, state) => _check(),
        ),
      ],
      child: HomeTopBar(
        unreadCount: announcements + releases,
        ringTick: _ringTick,
        onNotificationTap: () => context.pushNamed(RouteName.notifications),
      ),
    );
  }
}
