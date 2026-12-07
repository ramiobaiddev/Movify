import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/features/reminders/domain/entities/notification_prefs.dart';
import 'package:movify/features/see_all/presentation/widgets/filter_bar/pill_item.dart';
import 'package:movify/l10n/app_localizations.dart';

/// "Remind me: On the day | 1 day before" (Figma "Remind me").
class RemindWhenCard extends StatelessWidget {
  const RemindWhenCard({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  final RemindWhen selected;
  final ValueChanged<RemindWhen> onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final text = Theme.of(context).textTheme;
    final local = AppLocalizations.of(context)!;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.surfaceProfileRow,
        borderRadius: BorderRadius.circular(Radii.md),
      ),
      child: Padding(
        padding: const EdgeInsets.all(Space.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.calendar_today_outlined,
                  size: 24,
                  color: colors.iconSecondary,
                ),
                const SizedBox(width: Space.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(local.remindMe, style: text.titleSmall),
                      const SizedBox(height: Space.xsm),
                      Text(
                        local.reminderTimingDescription,
                        style: text.bodySmall?.copyWith(
                          color: colors.textContrast,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: Space.md),
            Container(
              padding: const EdgeInsets.all(Space.xsm),
              decoration: BoxDecoration(
                color: colors.surfaceContainerTonal,
                borderRadius: BorderRadius.circular(Radii.md),
                border: Border.all(
                  color: colors.surfaceDivider.withValues(alpha: 0.6),
                ),
              ),
              child: Row(
                spacing: Space.xsm,
                children: [
                  Expanded(
                    child: PillItem(
                      title: local.onTheDay,
                      isSelected: selected == RemindWhen.onTheDay,
                      onTap: () => onChanged(RemindWhen.onTheDay),
                    ),
                  ),
                  Expanded(
                    child: PillItem(
                      title: local.oneDayBefore,
                      isSelected: selected == RemindWhen.dayBefore,
                      onTap: () => onChanged(RemindWhen.dayBefore),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
