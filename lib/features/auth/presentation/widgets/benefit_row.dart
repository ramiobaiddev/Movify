import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';

/// One tick and a line of what signing in gives.
class BenefitRow extends StatelessWidget {
  const BenefitRow(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) => Row(
    spacing: Space.md,
    children: [
      Icon(Icons.check_rounded, size: 20, color: context.colors.primary300),
      Expanded(
        child: Text(
          text,
          style: Theme.of(
            context,
          ).textTheme.bodyLarge?.copyWith(color: context.colors.textPrimary),
        ),
      ),
    ],
  );
}
