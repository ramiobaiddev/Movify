import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movify/core/analytics/app_analytics.dart';
import 'package:movify/features/reminders/domain/announcement_topic.dart';
import 'package:movify/features/reminders/domain/entities/favorite_series.dart';
import 'package:movify/features/reminders/domain/entities/notification_prefs.dart';
import 'package:movify/features/reminders/domain/entities/reminder.dart';
import 'package:movify/features/reminders/domain/favorite_reminder_sync.dart';
import 'package:movify/features/reminders/domain/reminder_notifier.dart';
import 'package:movify/features/reminders/domain/reminder_planner.dart';
import 'package:movify/features/reminders/domain/repo/reminder_repo.dart';
import 'package:movify/features/reminders/domain/unseen_releases.dart';
import 'package:movify/features/reminders/presentation/cubit/reminder_state.dart';

/// App-wide reminders and notification preferences.
///
/// Every change rebuilds the whole device schedule from what is saved, so the
/// schedule can never drift from the list.
class ReminderCubit extends Cubit<ReminderState> {
  ReminderCubit(
    this._repo,
    this._notifier,
    this._topic,
    this._favoriteSync, {
    DateTime Function()? now,
    AppAnalytics? analytics,
    bool watchArrivals = false,
  })
    : _now = now ?? DateTime.now,
      _watchArrivals = watchArrivals,
      _analytics = analytics,
      super(const ReminderState(isLoading: true));

  final AppAnalytics? _analytics;
  final ReminderRepo _repo;
  final ReminderNotifier _notifier;
  final AnnouncementTopic _topic;
  final FavoriteReminderSync _favoriteSync;
  List<FavoriteSeries> _favorites = const [];
  bool _syncing = false;
  bool _syncAgain = false;
  final DateTime Function() _now;

  /// Whether to count again when the next release arrives while the app is
  /// open. Off in tests, which must not leave a timer running.
  final bool _watchArrivals;
  Timer? _arrivalTimer;

  /// Also runs at app start, which repairs the schedule after an update or
  /// anything else that cleared it.
  Future<void> load() async {
    await _refresh();
    await _syncTopic();
  }

  /// Adds the reminder, or replaces the one with the same key (a release date
  /// that moved, say).
  Future<void> save(Reminder reminder) async {
    await _repo.save(reminder);
    await _repo.undismiss(reminder.key);
    await _refresh();
  }

  /// The user tapped Remind me. Same as [save], and reported to analytics;
  /// [save] alone is for rewrites such as a moved release date.
  Future<void> setReminder(Reminder reminder) async {
    await save(reminder);
    _analytics?.logReminderSet(
      contentType: reminder.contentType.text,
      isEpisode: reminder.isEpisode,
    );
  }

  /// Removing an automatic reminder remembers it, so the next sync does not
  /// bring it back.
  Future<void> remove(String key) async {
    final removed = state.reminders.where((r) => r.key == key).toList();
    // Drop it from the list at once so a swiped row leaves the tree in the
    // same frame; the refresh below confirms it from storage.
    _publish(
      state.reminders.where((r) => r.key != key).toList(),
      state.prefs,
      state.releasesLastSeen,
    );
    await _repo.remove(key);
    if (removed.any((r) => r.auto)) {
      await _repo.dismiss(key);
    }
    await _refresh();
  }

  /// Forces a fresh sync of the latest known favorites (e.g. pull-to-refresh).
  Future<void> refreshFavorites() => syncFavorites(_favorites, force: true);

  /// Creates reminders for the announced episodes of favorite series. Calls
  /// that arrive while one is running are merged into a single follow-up.
  Future<void> syncFavorites(
    List<FavoriteSeries> favorites, {
    bool force = false,
  }) async {
    _favorites = favorites;
    if (_syncing) {
      _syncAgain = true;

      return;
    }
    _syncing = true;
    try {
      do {
        _syncAgain = false;
        if (await _favoriteSync.sync(_favorites, force: force)) {
          await _refresh();
        }
      } while (_syncAgain && !isClosed);
    } finally {
      _syncing = false;
    }
  }

  Future<void> savePrefs(NotificationPrefs prefs) async {
    final announcementsChanged =
        prefs.announcementsEnabled != state.prefs.announcementsEnabled;
    final favoritesChanged =
        prefs.favoritesEnabled != state.prefs.favoritesEnabled;
    await _repo.savePrefs(prefs);
    await _refresh();
    if (announcementsChanged) {
      await _syncTopic();
    }
    if (favoritesChanged) {
      await syncFavorites(_favorites, force: true);
    }
  }

  /// Makes the push topic match the switch. A failure (offline) is retried on
  /// the next launch, which calls [load] again.
  Future<void> _syncTopic() async {
    try {
      await _topic.setSubscribed(subscribed: state.prefs.announcementsEnabled);
    } on Object {
      return;
    }
  }

  Future<void> _refresh() async {
    final reminders = await _repo.getAll();
    final prefs = await _repo.getPrefs();
    final releasesSeen = await _repo.getReleasesLastSeen();
    if (isClosed) {
      return;
    }
    _publish(reminders, prefs, releasesSeen);

    if (prefs.remindersEnabled) {
      await _notifier.schedule(
        planSlots(reminders: reminders, prefs: prefs, now: _now()),
      );
    } else {
      await _notifier.cancelAll();
    }
  }

  /// The user is looking at Releases: clears the number on the bell.
  Future<void> markReleasesSeen() async {
    if (state.unseenReleases == 0) {
      return;
    }
    final now = _now();
    await _repo.markReleasesSeen(now);
    if (!isClosed) {
      _publish(state.reminders, state.prefs, now);
    }
  }

  /// Counts again which releases have arrived. Cheap, so the app calls it
  /// whenever it comes back to the foreground.
  void refreshArrivals() {
    if (isClosed || state.isLoading) {
      return;
    }
    _publish(state.reminders, state.prefs, state.releasesLastSeen);
  }

  void _publish(
    List<Reminder> reminders,
    NotificationPrefs prefs,
    DateTime? releasesSeen,
  ) {
    final now = _now();
    emit(
      ReminderState(
        reminders: reminders,
        prefs: prefs,
        releasesLastSeen: releasesSeen,
        unseenReleases: countUnseenReleases(
          reminders: reminders,
          prefs: prefs,
          now: now,
          lastSeen: releasesSeen,
        ),
      ),
    );
    _armArrivalTimer(reminders, prefs, now);
  }

  /// Counts again when the next release arrives while the app is open, so
  /// the number on the bell appears when the reminder fires.
  void _armArrivalTimer(
    List<Reminder> reminders,
    NotificationPrefs prefs,
    DateTime now,
  ) {
    _arrivalTimer?.cancel();
    if (!_watchArrivals) {
      return;
    }
    final next = nextArrival(reminders: reminders, prefs: prefs, now: now);
    if (next == null) {
      return;
    }
    final wait = next.difference(now);
    if (wait > const Duration(hours: 24)) {
      return;
    }
    _arrivalTimer = Timer(wait + const Duration(seconds: 1), refreshArrivals);
  }

  @override
  Future<void> close() {
    _arrivalTimer?.cancel();

    return super.close();
  }
}
