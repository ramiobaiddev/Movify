import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/core/design_system/primitives/brand_colors.dart';

enum AppSnackBarTone { neutral, success, error }

SnackBar buildAppSnackBar({
  required AppColors colors,
  required TextTheme textTheme,
  required String text,
  AppSnackBarTone tone = AppSnackBarTone.neutral,
  Color? color,
  IconData? icon,
  SnackBarAction? action,
  Duration duration = const Duration(seconds: 3),
  bool showCloseIcon = false,
}) {
  final backgroundColor =
      color ??
      switch (tone) {
        AppSnackBarTone.neutral => colors.surfaceBottomSheet,
        AppSnackBarTone.success => colors.surfaceSuccess,
        AppSnackBarTone.error => colors.surfaceError,
      };
  final isColored = color != null || tone != AppSnackBarTone.neutral;
  final foregroundColor = isColored
      ? (ThemeData.estimateBrightnessForColor(backgroundColor) ==
                Brightness.light
            ? BrandColors.neutral800
            : BrandColors.neutral0)
      : colors.textPrimary;
  final resolvedIcon =
      icon ??
      switch (tone) {
        AppSnackBarTone.neutral => null,
        AppSnackBarTone.success => Icons.check_circle_rounded,
        AppSnackBarTone.error => Icons.error_outline_rounded,
      };

  return SnackBar(
    backgroundColor: backgroundColor,
    behavior: SnackBarBehavior.floating,
    duration: duration,
    showCloseIcon: showCloseIcon,
    closeIconColor: foregroundColor,
    action: action,
    content: Row(
      children: [
        if (resolvedIcon != null) ...[
          Icon(resolvedIcon, size: 18, color: foregroundColor),
          const SizedBox(width: Space.sm),
        ],
        Expanded(
          child: Text(
            text,
            style: textTheme.bodyMedium?.copyWith(color: foregroundColor),
          ),
        ),
      ],
    ),
  );
}

void showSnackBar(
  BuildContext context, {
  required String text,
  AppSnackBarTone tone = AppSnackBarTone.neutral,
  Color? color,
  IconData? icon,
  SnackBarAction? action,
  Duration duration = const Duration(seconds: 3),
  bool showCloseIcon = false,
}) => showSnackBarOn(
  ScaffoldMessenger.of(context),
  colors: context.colors,
  textTheme: Theme.of(context).textTheme,
  text: text,
  tone: tone,
  color: color,
  icon: icon,
  action: action,
  duration: duration,
  showCloseIcon: showCloseIcon,
);

/// Variant for async callbacks where [BuildContext] may unmount before the
/// snackbar is shown (capture `messenger`, `colors`, and `textTheme` upfront).
void showSnackBarOn(
  ScaffoldMessengerState messenger, {
  required AppColors colors,
  required TextTheme textTheme,
  required String text,
  AppSnackBarTone tone = AppSnackBarTone.neutral,
  Color? color,
  IconData? icon,
  SnackBarAction? action,
  Duration duration = const Duration(seconds: 3),
  bool showCloseIcon = false,
}) {
  messenger
    ..hideCurrentSnackBar()
    ..showSnackBar(
      buildAppSnackBar(
        colors: colors,
        textTheme: textTheme,
        text: text,
        tone: tone,
        color: color,
        icon: icon,
        action: action,
        duration: duration,
        showCloseIcon: showCloseIcon,
      ),
    );
}
