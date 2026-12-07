import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/core/paging/widgets/paged_error_view.dart';
import 'package:movify/features/reminders/presentation/cubit/announcements_cubit.dart';
import 'package:movify/features/reminders/presentation/cubit/announcements_state.dart';
import 'package:movify/features/reminders/presentation/widgets/announcement_tile.dart';
import 'package:movify/l10n/app_localizations.dart';

/// The Announcements list. Opening it marks everything as seen, and pulling
/// down loads the latest.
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
    final local = AppLocalizations.of(context)!;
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
          if (state.status == AnnouncementsStatus.error) {
            return PagedErrorView(
              message: local.couldNotLoadAnnouncements,
              onRetry: context.read<AnnouncementsCubit>().load,
            );
          }

          return Center(child: Text(local.noAnnouncementsYet, style: muted));
        }

        return RefreshIndicator(
          onRefresh: context.read<AnnouncementsCubit>().load,
          child: ListView.builder(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: Space.lg),
            itemCount: state.items.length,
            itemBuilder: (_, i) =>
                AnnouncementTile(announcement: state.items[i]),
          ),
        );
      },
    );
  }
}
