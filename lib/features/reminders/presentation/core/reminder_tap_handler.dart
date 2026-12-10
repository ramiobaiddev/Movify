import 'package:go_router/go_router.dart';
import 'package:movify/core/di/service_locator.dart';
import 'package:movify/core/routing/route_name.dart';
import 'package:movify/core/routing/route_paths.dart';
import 'package:movify/features/reminders/data/reminder_payload.dart';
import 'package:movify/features/reminders/domain/repo/reminder_repo.dart';
import 'package:movify/features/reminders/presentation/core/reminder_links.dart';

/// Opens what a tapped reminder notification points at.
Future<void> handleReminderTap(String? payload) async {
  final target = ReminderPayload.parse(payload);
  final router = getIt<GoRouter>();

  switch (target) {
    case OpenTitle():
      final reminders = await getIt<ReminderRepo>().getAll();
      final match = reminders.where(
        (r) =>
            r.id == target.id &&
            r.contentType == target.contentType &&
            (!target.isEpisode ||
                (r.seasonNumber == target.seasonNumber &&
                    r.episodeNumber == target.episodeNumber)),
      );
      if (match.isNotEmpty) {
        openReminderTitle(router, match.first);
      } else {
        // The reminder was cleared or un-favorited after its notification
        // was shown. The payload still says what it was about, so open that.
        openTitleFromPayload(router, target);
      }
    case OpenComingUp():
      if (router.routerDelegate.currentConfiguration.uri.path !=
          RoutePaths.comingUp) {
        router.pushNamed(RouteName.comingUp);
      }
    case null:
      return;
  }
}

/// Opens Notifications, where announcements live. A pushed announcement
/// carries no title to open, so a tap on it lands here.
void openNotificationsInbox() {
  final router = getIt<GoRouter>();
  if (router.routerDelegate.currentConfiguration.uri.path !=
      RoutePaths.notifications) {
    router.pushNamed(RouteName.notifications);
  }
}
