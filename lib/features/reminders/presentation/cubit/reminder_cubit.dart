import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movify/features/reminders/domain/announcement_topic.dart';
import 'package:movify/features/reminders/domain/entities/notification_prefs.dart';
import 'package:movify/features/reminders/domain/entities/reminder.dart';
import 'package:movify/features/reminders/domain/reminder_notifier.dart';
import 'package:movify/features/reminders/domain/reminder_planner.dart';
import 'package:movify/features/reminders/domain/repo/reminder_repo.dart';
import 'package:movify/features/reminders/presentation/cubit/reminder_state.dart';

/// App-wide reminders and notification preferences.
///
/// Every change rebuilds the whole device schedule from what is saved, so the
/// schedule can never drift from the list.
class ReminderCubit extends Cubit<ReminderState> {
  ReminderCubit(
    this._repo,
    this._notifier,
    this._topic, {
    DateTime Function()? now,
  })
    : _now = now ?? DateTime.now,
      super(const ReminderState());

  final ReminderRepo _repo;
  final ReminderNotifier _notifier;
  final AnnouncementTopic _topic;
  final DateTime Function() _now;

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
    await _refresh();
  }

  Future<void> remove(String key) async {
    await _repo.remove(key);
    await _refresh();
  }

  Future<void> savePrefs(NotificationPrefs prefs) async {
    final announcementsChanged =
        prefs.announcementsEnabled != state.prefs.announcementsEnabled;
    await _repo.savePrefs(prefs);
    await _refresh();
    if (announcementsChanged) {
      await _syncTopic();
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
    if (isClosed) {
      return;
    }
    emit(ReminderState(reminders: reminders, prefs: prefs));

    if (prefs.remindersEnabled) {
      await _notifier.schedule(
        planSlots(reminders: reminders, prefs: prefs, now: _now()),
      );
    } else {
      await _notifier.cancelAll();
    }
  }
}
