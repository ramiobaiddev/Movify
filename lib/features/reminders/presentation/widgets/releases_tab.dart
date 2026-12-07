import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/features/reminders/presentation/core/reminder_links.dart';
import 'package:movify/features/reminders/presentation/cubit/reminder_cubit.dart';
import 'package:movify/features/reminders/presentation/cubit/reminder_state.dart';
import 'package:movify/features/reminders/presentation/widgets/reminder_tile.dart';
import 'package:movify/l10n/app_localizations.dart';
import 'package:movify/shared/presentation/widgets/swipe_to_remove.dart';

/// Releases the user asked about whose reminder has fired or whose day has
/// passed, newest first. Opening it marks them as seen.
class ReleasesTab extends StatefulWidget {
  const ReleasesTab({super.key});

  @override
  State<ReleasesTab> createState() => _ReleasesTabState();
}

class _ReleasesTabState extends State<ReleasesTab> {
  @override
  void initState() {
    super.initState();
    context.read<ReminderCubit>().markReleasesSeen();
  }

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final local = AppLocalizations.of(context)!;

    return BlocConsumer<ReminderCubit, ReminderState>(
      // A release can arrive while the tab is open, or the list can load late.
      listenWhen: (previous, current) =>
          current.unseenReleases > 0 &&
          previous.unseenReleases != current.unseenReleases,
      listener: (context, _) => context.read<ReminderCubit>().markReleasesSeen(),
      builder: (context, state) {
        if (state.isLoading) {
          return const Center(child: CircularProgressIndicator.adaptive());
        }
        final out = state.reminders
            .where((r) => r.hasArrived(now, state.prefs))
            .toList()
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
