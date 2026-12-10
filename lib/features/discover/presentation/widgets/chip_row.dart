import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/tokens/spacing.dart';
import 'package:movify/features/discover/presentation/widgets/outline_filter_button.dart';

class ChipRow extends StatelessWidget {
  const ChipRow({
    super.key,
    required this.labels,
    required this.startIndex,
    required this.onTap,
  });

  final List<String> labels;
  final int startIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) => Row(
    spacing: Space.sm,
    children: [
      for (var i = 0; i < labels.length; i++)
        Expanded(
          child: OutlinedFilterButton(
            label: labels[i],
            onTap: () => onTap(startIndex + i),
          ),
        ),
    ],
  );
}
