import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/core/di/service_locator.dart';
import 'package:movify/core/notification/notification_service.dart';
import 'package:movify/core/routing/route_paths.dart';
import 'package:movify/core/utils/enums/content_type.dart';
import 'package:movify/features/favorite/presentation/cubits/favorite_cubit.dart';
import 'package:movify/features/favorite/presentation/cubits/favorite_state.dart';
import 'package:movify/features/reminders/data/reminder_payload.dart';
import 'package:movify/features/reminders/domain/entities/favorite_series.dart';
import 'package:movify/features/reminders/presentation/core/reminder_tap_handler.dart';
import 'package:movify/features/reminders/presentation/cubit/announcements_cubit.dart';
import 'package:movify/features/reminders/presentation/cubit/notification_access_cubit.dart';
import 'package:movify/features/reminders/presentation/cubit/reminder_cubit.dart';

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
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    // The favorites may have loaded before this widget was built.
    _sync(context.read<FavoriteCubit>().state);
    WidgetsBinding.instance.addPostFrameCallback((_) => _openLaunchTarget());
  }

  /// Opens what the notification that launched the app points at, once the
  /// router has left the splash. Pushing earlier is undone: until the session
  /// and settings are known, the redirect sends every location back to root.
  void _openLaunchTarget() {
    final payload = NotificationService.instance.consumeLaunchPayload();
    if (payload == null) {
      return;
    }

    void open() {
      if (ReminderPayload.isReminder(payload)) {
        handleReminderTap(payload);
      } else {
        openNotificationsInbox();
      }
    }

    final delegate = getIt<GoRouter>().routerDelegate;
    bool settled() {
      final configuration = delegate.currentConfiguration;

      return configuration.isNotEmpty &&
          configuration.uri.path != RoutePaths.root;
    }

    if (settled()) {
      open();

      return;
    }

    Timer? giveUp;
    void onRouteChanged() {
      if (!settled()) {
        return;
      }
      delegate.removeListener(onRouteChanged);
      giveUp?.cancel();
      open();
    }

    delegate.addListener(onRouteChanged);
    // Never hold the tap forever, e.g. when the app stays on the splash.
    giveUp = Timer(const Duration(seconds: 10), () {
      delegate.removeListener(onRouteChanged);
    });
  }

  @override
  void dispose() {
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
  Widget build(BuildContext context) => BlocListener<FavoriteCubit, FavoriteState>(
    listenWhen: (previous, current) => current is FavoriteLoaded,
    listener: (_, state) => _sync(state),
    child: widget.child,
  );
}
