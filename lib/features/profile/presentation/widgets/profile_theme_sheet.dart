import 'package:movify/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movify/core/theme/cubit/theme_cubit.dart';
import 'package:movify/shared/presentation/widgets/bottom_sheet/app_selection_bottom_sheet.dart';
import 'package:movify/l10n/app_localizations.dart';

/// Theme mode selection bottom sheet utilizing [AppSelectionBottomSheet].
abstract final class ProfileThemeSheet {
  static Future<void> show(BuildContext context) async {
    final currentMode = context.read<ThemeCubit>().state.mode;
    final l10n = AppLocalizations.of(context)!;

    final picked = await AppSelectionBottomSheet.show<ThemeMode>(
      context,
      title: l10n.appearance,
      options: [
        AppSelectionOption(l10n.darkMode, ThemeMode.dark),
        AppSelectionOption(l10n.lightMode, ThemeMode.light),
        AppSelectionOption(l10n.systemDefault, ThemeMode.system),
      ],
      selectedValue: currentMode,
    );

    if (picked != null && context.mounted) {
      context.read<ThemeCubit>().setThemeMode(picked);
    }
  }
}
