import 'dart:async';

import 'package:flutter/foundation.dart';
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

    final batches = _groupByFireTime(slots);
    for (final batch in batches) {
      for (final item in batch.notifications) {
        await _plugin.zonedSchedule(
          id: item.id,
          title: item.title,
          body: item.body,
          // Only the instant matters, so UTC avoids needing the device zone.
          scheduledDate: tz.TZDateTime.from(batch.fireAt, tz.UTC),
          notificationDetails: item.details,
          androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
          payload: item.payload,
        );
      }
    }
    _armTimer(batches);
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
  void _armTimer(List<_FireBatch> batches) {
    final now = DateTime.now();
    final next = batches.where((b) => b.fireAt.isAfter(now)).firstOrNull;
    if (next == null) {
      return;
    }
    final wait = next.fireAt.difference(now);
    if (wait > const Duration(hours: 24)) {
      return;
    }

    _timer = Timer(wait, () async {
      for (final item in next.notifications) {
        await _plugin.cancel(id: item.id);
        await _plugin.show(
          id: item.id,
          title: item.title,
          body: item.body,
          notificationDetails: item.details,
          payload: item.payload,
        );
      }
      _armTimer(batches);
    });
  }

  static List<_FireBatch> _groupByFireTime(List<ReminderSlot> slots) {
    final grouped = <DateTime, List<ReminderSlot>>{};
    for (final slot in slots) {
      grouped.putIfAbsent(slot.fireAt, () => []).add(slot);
    }

    return [
      for (final entry in grouped.entries)
        _FireBatch.fromSlots(entry.key, entry.value),
    ]..sort((a, b) => a.fireAt.compareTo(b.fireAt));
  }
}

class _FireBatch {
  const _FireBatch(this.fireAt, this.notifications);

  factory _FireBatch.fromSlots(DateTime fireAt, List<ReminderSlot> slots) {
    final dayWord = slots.first.daysAhead == 0 ? 'today' : 'tomorrow';
    final isGrouped = slots.length > 1;
    final alertBehavior = isGrouped
        ? GroupAlertBehavior.summary
        : GroupAlertBehavior.all;

    final notifications = <_ScheduledNotification>[
      for (final slot in slots)
        _ScheduledNotification(
          id: slot.notificationId,
          title: slot.reminder.title,
          body: slot.reminder.isEpisode
              ? 'S${slot.reminder.seasonNumber} E${slot.reminder.episodeNumber} '
                    'is out $dayWord'
              : 'Out $dayWord',
          payload: ReminderPayload.forSlot(slot),
          details: _details(alertBehavior: alertBehavior),
        ),
    ];

    if (isGrouped && defaultTargetPlatform == TargetPlatform.android) {
      final labels = [for (final s in slots) s.reminder.label];
      final preview = labels.length <= 3
          ? labels.join(', ')
          : '${labels.take(2).join(', ')}, +${labels.length - 2} more';

      notifications.add(
        _ScheduledNotification(
          id: _summaryId(fireAt),
          title: '${slots.length} releases out $dayWord',
          body: preview,
          payload: ReminderPayload.comingUp,
          details: _details(
            alertBehavior: GroupAlertBehavior.summary,
            isSummary: true,
          ),
        ),
      );
    }

    return _FireBatch(fireAt, notifications);
  }

  final DateTime fireAt;
  final List<_ScheduledNotification> notifications;

  static const _group = 'release_reminders';

  static NotificationDetails _details({
    required GroupAlertBehavior alertBehavior,
    bool isSummary = false,
  }) => NotificationDetails(
    android: AndroidNotificationDetails(
      'release_reminders',
      'Release reminders',
      channelDescription:
          'Tells you when a movie or episode you follow comes out.',
      importance: Importance.high,
      priority: Priority.high,
      icon: '@drawable/ic_launcher_monochrome',
      groupKey: _group,
      setAsGroupSummary: isSummary,
      groupAlertBehavior: alertBehavior,
    ),
    iOS: const DarwinNotificationDetails(
      sound: 'default',
      threadIdentifier: _group,
    ),
  );

  static int _summaryId(DateTime fireAt) {
    var hash = 0x811c9dc5;
    for (final unit in 'summary:${fireAt.millisecondsSinceEpoch}'.codeUnits) {
      hash = ((hash ^ unit) * 0x01000193) & 0x7fffffff;
    }

    return hash;
  }
}

class _ScheduledNotification {
  const _ScheduledNotification({
    required this.id,
    required this.title,
    required this.body,
    required this.payload,
    required this.details,
  });

  final int id;
  final String title;
  final String body;
  final String payload;
  final NotificationDetails details;
}
