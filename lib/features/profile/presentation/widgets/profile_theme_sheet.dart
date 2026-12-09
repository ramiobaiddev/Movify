import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/core/theme/cubit/theme_cubit.dart';
import 'package:movify/l10n/app_localizations.dart';
import 'package:movify/shared/presentation/widgets/bottom_sheet/app_selection_bottom_sheet.dart';

/// Theme mode selection bottom sheet utilizing [AppSelectionBottomSheet].
abstract final class ProfileThemeSheet {
  static Future<void> show(BuildContext context) async {
    final currentMode = context.read<ThemeCubit>().state.mode;
    final l10n = AppLocalizations.of(context)!;

    final picked = await AppSelectionBottomSheet.show<ThemeMode>(
      context,
      title: l10n.appearance,

      options: [
        AppSelectionOption(
          l10n.dark,
          ThemeMode.dark,
          iconData: Icons.dark_mode_outlined,
        ),
        AppSelectionOption(
          l10n.light,
          ThemeMode.light,
          iconData: Icons.light_mode_outlined,
        ),
        AppSelectionOption(
          l10n.systemDefault,
          ThemeMode.system,
          iconData: Icons.settings,
        ),
      ],
      selectedValue: currentMode,
    );

    if (picked != null && context.mounted) {
      context.read<ThemeCubit>().setThemeMode(picked);
    }
  }
}
