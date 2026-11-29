import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/features/reminders/domain/entities/reminder.dart';
import 'package:movify/features/reminders/presentation/core/reminder_links.dart';
import 'package:movify/features/reminders/presentation/cubit/reminder_cubit.dart';
import 'package:movify/features/reminders/presentation/cubit/reminder_state.dart';
import 'package:movify/features/reminders/presentation/widgets/coming_up_empty.dart';
import 'package:movify/features/reminders/presentation/widgets/reminder_tile.dart';
import 'package:movify/features/see_all/presentation/widgets/top_bar/see_all_top_bar.dart';

/// Coming up for you (Figma 643:5455): reminders that have not fired yet, then
/// the ones that are already out. Needs the app-wide [ReminderCubit].
class ComingUpScreen extends StatelessWidget {
  const ComingUpScreen({super.key});

  void _clear(BuildContext context, Reminder reminder) {
    final cubit = context.read<ReminderCubit>();
    cubit.remove(reminder.key);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: const Text('Reminder removed'),
          action: SnackBarAction(
            label: 'Undo',
            onPressed: () => cubit.save(reminder),
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();

    return Scaffold(
      backgroundColor: context.colors.surfacePrimary,
      body: SafeArea(
        child: BlocBuilder<ReminderCubit, ReminderState>(
          builder: (context, state) {
            final coming = state.reminders
                .where((r) => !r.isOut(now))
                .toList();
            final out = state.reminders.where((r) => r.isOut(now)).toList()
              ..sort((a, b) => b.releaseDate.compareTo(a.releaseDate));

            Widget tile(Reminder reminder) => ReminderTile(
              reminder: reminder,
              prefs: state.prefs,
              now: now,
              onTap: () => context.openReminder(reminder),
              onClear: () => _clear(context, reminder),
            );

            return CustomScrollView(
              slivers: [
                const SliverPadding(
                  padding: EdgeInsets.symmetric(horizontal: Space.lg),
                  sliver: SliverToBoxAdapter(
                    child: SeeAllTopBar(
                      title: 'Coming Up for You',
                      showResetButton: false,
                    ),
                  ),
                ),
                if (state.reminders.isEmpty)
                  const SliverFillRemaining(
                    hasScrollBody: false,
                    child: ComingUpEmpty(),
                  ),
                if (coming.isNotEmpty) ...[
                  const _Heading('Coming up'),
                  SliverList.builder(
                    itemCount: coming.length,
                    itemBuilder: (_, i) => tile(coming[i]),
                  ),
                ],
                if (out.isNotEmpty) ...[
                  const _Heading('Already out'),
                  SliverList.builder(
                    itemCount: out.length,
                    itemBuilder: (_, i) => tile(out[i]),
                  ),
                ],
                const SliverToBoxAdapter(child: SizedBox(height: Space.lg)),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _Heading extends StatelessWidget {
  const _Heading(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => SliverToBoxAdapter(
    child: Padding(
      padding: const EdgeInsets.fromLTRB(
        Space.lg,
        Space.lg,
        Space.lg,
        Space.sm,
      ),
      child: Text(
        text,
        style: Theme.of(
          context,
        ).textTheme.labelLarge?.copyWith(color: context.colors.textContrast),
      ),
    ),
  );
}
