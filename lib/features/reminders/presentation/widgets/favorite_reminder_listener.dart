import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/core/di/service_locator.dart';
import 'package:movify/core/notification/notification_service.dart';
import 'package:movify/core/remote_config/remote_config_service.dart';
import 'package:movify/core/routing/route_paths.dart';
import 'package:movify/core/utils/enums/content_type.dart';
import 'package:movify/features/auth/presentation/cubits/session_cubit.dart';
import 'package:movify/features/auth/presentation/cubits/session_state.dart';
import 'package:movify/features/favorite/presentation/cubits/favorite_cubit.dart';
import 'package:movify/features/favorite/presentation/cubits/favorite_state.dart';
import 'package:movify/features/reminders/data/reminder_payload.dart';
import 'package:movify/features/reminders/domain/entities/favorite_series.dart';
import 'package:movify/features/reminders/presentation/core/reminder_tap_handler.dart';
import 'package:movify/features/reminders/presentation/cubit/announcements_cubit.dart';
import 'package:movify/features/reminders/presentation/cubit/notification_access_cubit.dart';
import 'package:movify/features/reminders/presentation/cubit/reminder_cubit.dart';
import 'package:movify/features/settings/presentation/cubits/settings_cubit.dart';
import 'package:movify/features/settings/presentation/cubits/settings_state.dart';

/// Hands the favorite series to the reminders whenever the favorites load or
/// change, and when the app comes back to the foreground, which is what
/// creates episode reminders and refreshes the Notifications numbers. The sync itself decides whether it is due, so
/// most calls cost one small local read.
class FavoriteReminderListener extends StatefulWidget {
  const FavoriteReminderListener({super.key, required this.child});

  final Widget child;

  @override
  State<FavoriteReminderListener> createState() =>
      _FavoriteReminderListenerState();
}

class _FavoriteReminderListenerState extends State<FavoriteReminderListener>
    with WidgetsBindingObserver {
  late final GoRouter _router = getIt<GoRouter>();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _router.routerDelegate.addListener(_schedulePendingLaunchCheck);
    // The favorites may have loaded before this widget was built.
    _sync(context.read<FavoriteCubit>().state);
    _schedulePendingLaunchCheck();
  }

  void _schedulePendingLaunchCheck() {
    if (!NotificationService.instance.hasPendingLaunchPayload) {
      return;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }
      _tryOpenPendingLaunchNotification();
    });
  }

  void _tryOpenPendingLaunchNotification() {
    if (!NotificationService.instance.hasPendingLaunchPayload) {
      return;
    }
    final remoteConfig = RemoteConfigService.instance;
    if (remoteConfig.isMaintenanceMode || remoteConfig.isUpdateRequired) {
      return;
    }

    final session = context.read<SessionCubit>().state;
    final settings = context.read<SettingsCubit>().state;
    final isSessionReady =
        session is SessionAuthenticated || session is SessionGuest;
    final isSettingsReady =
        settings is SettingsLoaded && !settings.isFirstTime;
    if (!isSessionReady || !isSettingsReady) {
      return;
    }

    if (_router.routerDelegate.currentConfiguration.uri.path !=
        RoutePaths.home) {
      return;
    }

    final payload = NotificationService.instance.consumeLaunchPayload();
    if (ReminderPayload.isReminder(payload)) {
      handleReminderTap(payload);
    } else if (payload != null) {
      openNotificationsInbox();
    }
  }

  @override
  void dispose() {
    _router.routerDelegate.removeListener(_schedulePendingLaunchCheck);
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      // The user may have changed notifications in phone settings.
      context.read<NotificationAccessCubit>().refresh();
      // New announcements, and releases that arrived while the app was away.
      context.read<AnnouncementsCubit>().load();
      context.read<ReminderCubit>().refreshArrivals();
      _sync(context.read<FavoriteCubit>().state);
    }
  }

  void _sync(FavoriteState state) {
    if (state is! FavoriteLoaded) {
      return;
    }

    final items = [
      for (final f in state.ofType(ContentType.series))
        FavoriteSeries(
          id: f.specificId,
          title: f.title,
          posterPath: f.posterImage,
          backdropPath: f.backdropImage,
        ),
      for (final f in state.ofType(ContentType.movies))
        FavoriteSeries(
          id: f.specificId,
          title: f.title,
          posterPath: f.posterImage,
          backdropPath: f.backdropImage,
          contentType: ContentType.movies,
          releaseDate: DateTime.tryParse(f.date),
        ),
    ];
    context.read<ReminderCubit>().syncFavorites(items);
  }

  @override
  Widget build(BuildContext context) => MultiBlocListener(
    listeners: [
      BlocListener<FavoriteCubit, FavoriteState>(
        listenWhen: (previous, current) => current is FavoriteLoaded,
        listener: (_, state) => _sync(state),
      ),
      BlocListener<SessionCubit, SessionState>(
        listener: (_, _) => _schedulePendingLaunchCheck(),
      ),
      BlocListener<SettingsCubit, SettingsState>(
        listener: (_, _) => _schedulePendingLaunchCheck(),
      ),
    ],
    child: widget.child,
  );
}
