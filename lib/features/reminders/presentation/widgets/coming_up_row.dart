import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/features/home/presentation/widgets/rows/home_row_header.dart';
import 'package:movify/features/reminders/presentation/core/reminder_links.dart';
import 'package:movify/features/reminders/presentation/cubit/reminder_cubit.dart';
import 'package:movify/features/reminders/presentation/cubit/reminder_state.dart';
import 'package:movify/features/reminders/presentation/widgets/coming_up_card.dart';
import 'package:movify/features/reminders/presentation/widgets/notification_off_strip.dart';
import 'package:movify/l10n/app_localizations.dart';

/// Home row of releases the user is waiting for, soonest first. Collapses
/// when there are none.
class ComingUpRow extends StatelessWidget {
  const ComingUpRow({super.key});

  @override
  Widget build(BuildContext context) {
    final local = AppLocalizations.of(context)!;

    return BlocBuilder<ReminderCubit, ReminderState>(
      builder: (context, state) {
        final now = DateTime.now();
        final coming = state.reminders.where((r) => !r.isOut(now)).toList();
        if (coming.isEmpty) {
          return const SizedBox.shrink();
        }

        return Padding(
          padding: const EdgeInsets.only(bottom: Space.xl),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              HomeRowHeader(
                title: local.comingUpForYou,
                kindLabel: '${local.reminders} · ${coming.length}',
                onKindTap: context.openComingUp,
                onSeeAll: context.openComingUp,
              ),
              const SizedBox(height: Space.sm),
              const NotificationOffStrip(),
              SizedBox(
                height: ComingUpCard.rowHeight(context),
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: Space.lg),
                  itemCount: coming.length,
                  separatorBuilder: (_, _) => const SizedBox(width: Space.md),
                  itemBuilder: (context, index) => ComingUpCard(
                    key: ValueKey(coming[index].key),
                    reminder: coming[index],
                    onTap: () => context.openReminder(coming[index]),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
