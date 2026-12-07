import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';

/// Icon, title, blurb and a switch on a profile-row card (Figma "notification
/// list tile").
class NotificationToggleTile extends StatelessWidget {
  const NotificationToggleTile({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final text = Theme.of(context).textTheme;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.surfaceProfileRow,
        borderRadius: BorderRadius.circular(Radii.md),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: Space.lg,
          vertical: Space.md,
        ),
        child: Row(
          children: [
            Icon(icon, size: 24, color: colors.iconSecondary),
            const SizedBox(width: Space.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: text.titleSmall),
                  const SizedBox(height: Space.xsm),
                  Text(
                    subtitle,
                    style: text.bodySmall?.copyWith(color: colors.textContrast),
                  ),
                ],
              ),
            ),
            Switch(
              value: value,
              onChanged: onChanged,
              thumbColor: WidgetStatePropertyAll(colors.textOnImage),
              trackColor: WidgetStateProperty.resolveWith(
                (states) => states.contains(WidgetState.selected)
                    ? colors.buttonPrimary
                    : colors.surfaceContainerTonal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
