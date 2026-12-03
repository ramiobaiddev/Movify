import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/features/reminders/presentation/core/reminder_links.dart';
import 'package:movify/features/reminders/presentation/cubit/reminder_cubit.dart';
import 'package:movify/features/reminders/presentation/cubit/reminder_state.dart';
import 'package:movify/features/reminders/presentation/widgets/reminder_tile.dart';
import 'package:movify/features/reminders/presentation/widgets/swipe_to_remove.dart';
import 'package:movify/l10n/app_localizations.dart';

/// Releases the user asked about that are now out, newest first.
class ReleasesTab extends StatelessWidget {
  const ReleasesTab({super.key});

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final local = AppLocalizations.of(context)!;

    return BlocBuilder<ReminderCubit, ReminderState>(
      builder: (context, state) {
        final out = state.reminders.where((r) => r.isOut(now)).toList()
          ..sort((a, b) => b.releaseDate.compareTo(a.releaseDate));

        if (out.isEmpty) {
          return Center(
            child: Text(
              local.noReleasesYet,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: context.colors.textContrast,
              ),
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.symmetric(horizontal: Space.lg),
          itemCount: out.length,
          itemBuilder: (_, i) => SwipeToRemove(
            key: ValueKey(out[i].key),
            id: out[i].key,
            onRemove: () => context.read<ReminderCubit>().remove(out[i].key),
            child: ReminderTile(
              reminder: out[i],
              prefs: state.prefs,
              now: now,
              onTap: () => context.openReminder(out[i]),
            ),
          ),
        );
      },
    );
  }
}
