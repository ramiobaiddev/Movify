import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/core/routing/route_name.dart';
import 'package:movify/features/profile/presentation/widgets/clear_viewing_history_sheet.dart';
import 'package:movify/features/profile/presentation/widgets/profile_section.dart';
import 'package:movify/features/profile/presentation/widgets/profile_setting_tile.dart';
import 'package:movify/features/recently_viewed/presentation/cubit/viewing_history_cubit.dart';
import 'package:movify/l10n/app_localizations.dart';
import 'package:movify/shared/presentation/utils/show_snack_bar.dart';

/// Your data section containing viewing history and search history settings.
class ProfileDataSection extends StatelessWidget {
  const ProfileDataSection({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final l10n = AppLocalizations.of(context)!;

    return ProfileSection(
      title: l10n.yourData,
      children: [
        ProfileSettingTile(
          icon: Icons.history,
          trailing: Icon(
            Icons.arrow_forward_ios_rounded,
            color: colors.iconContrast,
            size: 18,
          ),
          title: l10n.searchHistory,
          onTap: () {
            context.pushNamed(RouteName.search);
          },
        ),
        ProfileSettingTile(
          icon: Icons.delete_outline_rounded,
          title: l10n.clearRecentHistory,
          onTap: () {
            ClearViewingHistorySheet.show(
              context,
              onConfirmClear: () async {
                final messenger = ScaffoldMessenger.of(context);
                final textTheme = Theme.of(context).textTheme;
                final cleared = await context
                    .read<ViewingHistoryCubit>()
                    .clear();
                showSnackBarOn(
                  messenger,
                  colors: colors,
                  textTheme: textTheme,
                  tone: cleared
                      ? AppSnackBarTone.success
                      : AppSnackBarTone.error,
                  text: cleared
                      ? l10n.viewingHistoryCleared
                      : l10n.clearViewingHistoryFailed,
                );
              },
            );
          },
        ),
      ],
    );
  }
}
