import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movify/core/analytics/app_analytics.dart';
import 'package:movify/core/notification/settings/domain/usecases/check_notification_permanently_denied_usecase.dart';
import 'package:movify/core/notification/settings/domain/usecases/get_notification_status_usecase.dart';
import 'package:movify/core/notification/settings/domain/usecases/open_notification_settings_usecase.dart';
import 'package:movify/core/notification/settings/domain/usecases/request_notification_permission_usecase.dart';
import 'package:movify/features/reminders/data/notification_prompt_store.dart';

/// What the phone currently allows. [granted] is null until first checked.
class NotificationAccess extends Equatable {
  const NotificationAccess({this.granted, this.permanentlyDenied = false});

  final bool? granted;

  /// The system will not show its dialog again; only phone settings can help.
  final bool permanentlyDenied;

  /// Known to be off. Unknown does not count, so nothing flashes at startup.
  bool get isOff => granted == false;

  @override
  List<Object?> get props => [granted, permanentlyDenied];
}

/// App-wide view of the notification permission, so reminders can tell the
/// user when they cannot reach them.
class NotificationAccessCubit extends Cubit<NotificationAccess> {
  NotificationAccessCubit({
    required GetNotificationStatusUseCase getStatus,
    required RequestNotificationPermissionUseCase requestPermission,
    required OpenNotificationSettingsUseCase openSettings,
    required CheckNotificationPermanentlyDeniedUseCase checkPermanentlyDenied,
    required NotificationPromptStore promptStore,
    this.cooldown = const Duration(days: 7),
    DateTime Function()? clock,
    AppAnalytics? analytics,
  }) : _analytics = analytics,
       _getStatus = getStatus,
       _requestPermission = requestPermission,
       _openSettings = openSettings,
       _checkPermanentlyDenied = checkPermanentlyDenied,
       _promptStore = promptStore,
       _clock = clock ?? DateTime.now,
       super(const NotificationAccess());

  final GetNotificationStatusUseCase _getStatus;
  final RequestNotificationPermissionUseCase _requestPermission;
  final OpenNotificationSettingsUseCase _openSettings;
  final CheckNotificationPermanentlyDeniedUseCase _checkPermanentlyDenied;
  final NotificationPromptStore _promptStore;
  final DateTime Function() _clock;
  final AppAnalytics? _analytics;

  /// Whether the user asked for the prompt now showing, and whether it has
  /// been answered yet. Both reset each time [shouldPrompt] says yes.
  bool _forced = false;
  bool _answered = false;

  /// How long to leave the user alone after they said "Not now".
  final Duration cooldown;

  Future<void> refresh() async {
    final granted = await _getStatus();
    final denied = !granted && await _checkPermanentlyDenied();
    emit(NotificationAccess(granted: granted, permanentlyDenied: denied));
  }

  /// Asks the system, or sends the user to phone settings when it will not
  /// ask again. Returns whether notifications are on afterwards.
  Future<bool> allow() async {
    if (state.permanentlyDenied) {
      await _openSettings();
      _report('opened_settings');

      return false;
    }
    await _requestPermission();
    await refresh();
    final granted = state.granted ?? false;
    _report(granted ? 'granted' : 'denied');

    return granted;
  }

  /// The sheet was closed without the user answering ("Not now", swipe down,
  /// back). Does nothing when [allow] already reported an answer.
  void dismissed() {
    if (!_answered) {
      _report('dismissed');
    }
  }

  void _report(String result) {
    _answered = true;
    _analytics?.logNotificationPromptResult(result: result, forced: _forced);
  }

  /// Whether the sheet should be shown now. An explicit tap on a reminder
  /// always asks; an automatic trigger waits out the [cooldown]. Counts as
  /// a prompt once it answers yes.
  Future<bool> shouldPrompt({required bool force}) async {
    await refresh();
    if (state.granted ?? true) {
      return false;
    }
    final now = _clock();
    final last = await _promptStore.lastPrompted();
    if (!force && last != null && now.difference(last) < cooldown) {
      return false;
    }
    await _promptStore.markPrompted(now);
    _forced = force;
    _answered = false;

    return true;
  }
}
