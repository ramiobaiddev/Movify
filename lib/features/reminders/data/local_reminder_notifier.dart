import 'dart:async';

import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:movify/features/reminders/data/reminder_payload.dart';
import 'package:movify/features/reminders/domain/entities/reminder_slot.dart';
import 'package:movify/features/reminders/domain/reminder_notifier.dart';
import 'package:timezone/timezone.dart' as tz;

/// Schedules reminders with the local notifications plugin. Nothing here needs
/// a server, so it works offline and for guests.
///
/// Alarms are inexact: Android may delay one by a few minutes to save battery,
/// and in return no exact-alarm permission is needed. While the app is open a
/// timer shows the next reminder on the dot instead.
class LocalReminderNotifier implements ReminderNotifier {
  LocalReminderNotifier(this._plugin);

  static const _channel = AndroidNotificationChannel(
    'release_reminders',
    'Release reminders',
    description: 'Tells you when a movie or episode you follow comes out.',
    importance: Importance.high,
  );

  static const _group = 'release_reminders';

  final FlutterLocalNotificationsPlugin _plugin;
  Timer? _timer;

  @override
  Future<void> schedule(List<ReminderSlot> slots) async {
    await cancelAll();

    final android = _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    await android?.createNotificationChannel(_channel);

    for (final slot in slots) {
      await _plugin.zonedSchedule(
        id: slot.notificationId,
        title: _title(slot),
        body: _body,
        // Only the instant matters, so UTC avoids needing the device zone.
        scheduledDate: tz.TZDateTime.from(slot.fireAt, tz.UTC),
        notificationDetails: _details,
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        payload: ReminderPayload.forSlot(slot),
      );
    }
    _armTimer(slots);
  }

  /// Cancels only reminder notifications, not pushes shown by the app.
  @override
  Future<void> cancelAll() async {
    _timer?.cancel();
    final pending = await _plugin.pendingNotificationRequests();
    for (final request in pending) {
      if (ReminderPayload.isReminder(request.payload)) {
        await _plugin.cancel(id: request.id);
      }
    }
  }

  /// Shows what is due next straight away while the app is running, and
  /// cancels the alarm that would show it again a little later.
  void _armTimer(List<ReminderSlot> slots) {
    final next = slots.where((s) => s.fireAt.isAfter(DateTime.now())).firstOrNull;
    if (next == null) {
      return;
    }
    final wait = next.fireAt.difference(DateTime.now());
    if (wait > const Duration(hours: 24)) {
      return;
    }

    _timer = Timer(wait, () async {
      for (final slot in slots.where((s) => s.fireAt == next.fireAt)) {
        await _plugin.cancel(id: slot.notificationId);
        await _plugin.show(
          id: slot.notificationId,
          title: _title(slot),
          body: _body,
          notificationDetails: _details,
          payload: ReminderPayload.forSlot(slot),
        );
      }
      _armTimer(slots);
    });
  }

  /// Notifications share a group, so Android stacks several under one
  /// summary while each keeps its own tap target.
  static const _details = NotificationDetails(
    android: AndroidNotificationDetails(
      'release_reminders',
      'Release reminders',
      channelDescription:
          'Tells you when a movie or episode you follow comes out.',
      importance: Importance.high,
      priority: Priority.high,
      icon: '@drawable/ic_launcher_monochrome',
      groupKey: _group,
    ),
    iOS: DarwinNotificationDetails(sound: 'default', threadIdentifier: _group),
  );

  static const _body = 'Tap to see the details.';

  String _title(ReminderSlot slot) =>
      '${slot.reminder.label} is out ${slot.daysAhead == 0 ? 'today' : 'tomorrow'}';
}
