import 'package:flutter/material.dart';
import 'package:movify/core/design_system/design_system.dart';

/// "At  9:00 AM": time of day for every reminder. Tap to change it.
class RemindTimeTile extends StatelessWidget {
  const RemindTimeTile({super.key, required this.time, required this.onChanged});

  final TimeOfDay time;
  final ValueChanged<TimeOfDay> onChanged;

  Future<void> _pick(BuildContext context) async {
    final picked = await showTimePicker(context: context, initialTime: time);
    if (picked != null) {
      onChanged(picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final text = Theme.of(context).textTheme;

    return Material(
      color: colors.surfaceProfileRow,
      borderRadius: BorderRadius.circular(Radii.md),
      child: InkWell(
        borderRadius: BorderRadius.circular(Radii.md),
        onTap: () => _pick(context),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: Space.lg,
            vertical: Space.md,
          ),
          child: Row(
            children: [
              Icon(Icons.schedule_rounded, size: 24, color: colors.iconSecondary),
              const SizedBox(width: Space.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('At', style: text.titleSmall),
                    const SizedBox(height: Space.xsm),
                    Text(
                      'Time of day for all reminders.',
                      style: text.bodySmall?.copyWith(
                        color: colors.textContrast,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                time.format(context),
                style: text.titleSmall?.copyWith(color: colors.primary300),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
