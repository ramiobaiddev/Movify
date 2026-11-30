import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/core/di/service_locator.dart';
import 'package:movify/core/notification/settings/domain/usecases/request_notification_permission_usecase.dart';
import 'package:movify/features/reminders/domain/entities/reminder.dart';
import 'package:movify/features/reminders/presentation/cubit/reminder_cubit.dart';
import 'package:movify/features/reminders/presentation/cubit/reminder_state.dart';
import 'package:movify/features/reminders/presentation/widgets/reminder_note.dart';

/// "Remind me" button for one release, and the line saying when the reminder
/// will fire once it is set. Needs the app-wide [ReminderCubit].
class ReminderSection extends StatefulWidget {
  const ReminderSection({
    super.key,
    required this.reminder,
    this.requestPermission,
  });

  final Reminder reminder;

  /// Asks the phone for notification permission. Defaults to the app's own.
  final Future<bool> Function()? requestPermission;

  @override
  State<ReminderSection> createState() => _ReminderSectionState();
}

class _ReminderSectionState extends State<ReminderSection> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _syncDate());
  }

  @override
  void didUpdateWidget(ReminderSection oldWidget) {
    super.didUpdateWidget(oldWidget);
    WidgetsBinding.instance.addPostFrameCallback((_) => _syncDate());
  }

  /// TMDB sometimes moves a release. When the saved reminder has the old date,
  /// rewrite it so the notification follows the new one.
  void _syncDate() {
    if (!mounted) {
      return;
    }
    final cubit = context.read<ReminderCubit>();
    final saved = cubit.state.reminders
        .where((r) => r.key == widget.reminder.key)
        .firstOrNull;
    if (saved != null && saved != widget.reminder) {
      cubit.save(widget.reminder);
    }
  }

  Future<void> _toggle(bool isSet) async {
    final cubit = context.read<ReminderCubit>();
    if (isSet) {
      await cubit.remove(widget.reminder.key);

      return;
    }

    final messenger = ScaffoldMessenger.of(context);
    final request =
        widget.requestPermission ??
        () => getIt<RequestNotificationPermissionUseCase>()();
    final granted = await request();
    await cubit.save(widget.reminder);
    if (!granted) {
      messenger.showSnackBar(
        const SnackBar(
          content: Text('Allow notifications to get this reminder.'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return BlocBuilder<ReminderCubit, ReminderState>(
      builder: (context, state) {
        final isSet = state.has(widget.reminder.key);

        return Column(
          children: [
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: () => _toggle(isSet),
                style: FilledButton.styleFrom(
                  animationDuration: Motion.resolve(context, Motion.short),
                  backgroundColor: isSet
                      ? colors.surfaceReminderButton
                      : colors.buttonPrimary,
                ),
                icon: AnimatedSwitcher(
                  duration: Motion.resolve(context, Motion.short),
                  child: Icon(
                    isSet
                        ? Icons.check_rounded
                        : Icons.notifications_none_rounded,
                    key: ValueKey(isSet),
                  ),
                ),
                label: AnimatedSwitcher(
                  duration: Motion.resolve(context, Motion.short),
                  child: Text(
                    isSet ? 'Reminder on' : 'Remind me',
                    key: ValueKey(isSet),
                  ),
                ),
              ),
            ),
            AnimatedSize(
              duration: Motion.resolve(context, Motion.medium),
              curve: Motion.standard,
              alignment: Alignment.topCenter,
              child: AnimatedSwitcher(
                duration: Motion.resolve(context, Motion.short),
                child: isSet
                    ? Padding(
                        key: const ValueKey('note'),
                        padding: const EdgeInsets.only(top: Space.sm),
                        child: ReminderNote(
                          reminder: widget.reminder,
                          prefs: state.prefs,
                        ),
                      )
                    : const SizedBox(key: ValueKey('none'), width: double.infinity),
              ),
            ),
          ],
        );
      },
    );
  }
}
