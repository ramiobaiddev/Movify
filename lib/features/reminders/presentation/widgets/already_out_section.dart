import 'package:flutter/material.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/features/reminders/domain/entities/notification_prefs.dart';
import 'package:movify/features/reminders/domain/entities/reminder.dart';
import 'package:movify/features/reminders/presentation/widgets/reminder_tile.dart';
import 'package:movify/features/reminders/presentation/widgets/swipe_to_remove.dart';
import 'package:movify/l10n/app_localizations.dart';

/// Releases that are already out, collapsed to one line until tapped (Figma
/// "Collapsed section"). Newest first.
class AlreadyOutSection extends StatefulWidget {
  const AlreadyOutSection({
    super.key,
    required this.reminders,
    required this.prefs,
    required this.now,
    required this.onOpen,
    required this.onRemove,
  });

  final List<Reminder> reminders;
  final NotificationPrefs prefs;
  final DateTime now;
  final ValueChanged<Reminder> onOpen;
  final ValueChanged<Reminder> onRemove;

  @override
  State<AlreadyOutSection> createState() => _AlreadyOutSectionState();
}

class _AlreadyOutSectionState extends State<AlreadyOutSection> {
  bool _open = false;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final local = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Divider(height: 1, color: colors.surfaceDivider),
        InkWell(
          onTap: () => setState(() => _open = !_open),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: Space.md),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Text(
                      local.alreadyOut,
                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                        color: colors.textContrast,
                      ),
                    ),
                    const SizedBox(width: Space.sm),
                    Text(
                      '${widget.reminders.length}',
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: colors.textContrast,
                      ),
                    ),
                  ],
                ),
                AnimatedRotation(
                  turns: _open ? 0.5 : 0,
                  duration: Motion.resolve(context, Motion.short),
                  curve: Motion.standard,
                  child: Icon(
                    Icons.keyboard_arrow_down,
                    color: colors.iconPrimary,
                  ),
                ),
              ],
            ),
          ),
        ),
        AnimatedSize(
          duration: Motion.resolve(context, Motion.medium),
          curve: Motion.standard,
          alignment: Alignment.topCenter,
          child: _open
              ? Column(
                  children: [
                    for (final reminder in widget.reminders)
                      SwipeToRemove(
                        key: ValueKey(reminder.key),
                        id: reminder.key,
                        onRemove: () => widget.onRemove(reminder),
                        child: ReminderTile(
                          reminder: reminder,
                          prefs: widget.prefs,
                          now: widget.now,
                          onTap: () => widget.onOpen(reminder),
                        ),
                      ),
                  ],
                )
              : const SizedBox(width: double.infinity),
        ),
      ],
    );
  }
}
