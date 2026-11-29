import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/features/reminders/presentation/cubit/announcements_cubit.dart';
import 'package:movify/features/reminders/presentation/cubit/announcements_state.dart';
import 'package:movify/features/reminders/presentation/widgets/announcement_tile.dart';

/// The Announcements list. Opening it marks everything as seen.
class AnnouncementsTab extends StatefulWidget {
  const AnnouncementsTab({super.key});

  @override
  State<AnnouncementsTab> createState() => _AnnouncementsTabState();
}

class _AnnouncementsTabState extends State<AnnouncementsTab> {
  @override
  void initState() {
    super.initState();
    context.read<AnnouncementsCubit>().markSeen();
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final muted = text.bodyMedium?.copyWith(color: context.colors.textContrast);

    return BlocConsumer<AnnouncementsCubit, AnnouncementsState>(
      // Items usually arrive after the tab opens, so mark them seen again.
      listenWhen: (previous, current) => previous.items != current.items,
      listener: (context, _) => context.read<AnnouncementsCubit>().markSeen(),
      builder: (context, state) {
        if (state.status == AnnouncementsStatus.loading && state.items.isEmpty) {
          return const Center(child: CircularProgressIndicator.adaptive());
        }
        if (state.items.isEmpty) {
          final failed = state.status == AnnouncementsStatus.error;

          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  failed
                      ? 'Could not load announcements'
                      : 'No announcements yet',
                  style: muted,
                ),
                if (failed)
                  TextButton(
                    onPressed: context.read<AnnouncementsCubit>().load,
                    child: const Text('Try again'),
                  ),
              ],
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.symmetric(horizontal: Space.lg),
          itemCount: state.items.length,
          itemBuilder: (_, i) => AnnouncementTile(announcement: state.items[i]),
        );
      },
    );
  }
}
