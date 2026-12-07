import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/l10n/app_localizations.dart';

/// Full-width toggle button for a release reminder ("Remind me" / "Reminder on").
class ReminderButton extends StatelessWidget {
  const ReminderButton({
    super.key,
    required this.isSet,
    required this.onPressed,
  });

  final bool isSet;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final isLight = Theme.of(context).brightness == Brightness.light;
    final local = AppLocalizations.of(context)!;
    return SizedBox(
      width: double.infinity,
      child: FilledButton(
        onPressed: onPressed,
        style: FilledButton.styleFrom(
          animationDuration: Motion.resolve(context, Motion.short),
          backgroundColor: isSet
              ? colors.surfaceReminderButton
              : colors.buttonPrimary,
          foregroundColor: isSet
              ? (isLight ? colors.primaryDefault : colors.textPrimary)
              : colors.textOnImage,
        ),
        child: AnimatedSwitcher(
          duration: Motion.resolve(context, Motion.short),
          child: Row(
            key: ValueKey(isSet),
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                isSet ? Icons.check_rounded : Icons.notifications_none_rounded,
                size: 18,
              ),
              const SizedBox(width: Space.sm),
              Text(isSet ? local.reminderOn : local.remindMe),
            ],
          ),
        ),
      ),
    );
  }
}
