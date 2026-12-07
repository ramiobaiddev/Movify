import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/tokens/spacing.dart';
import 'package:movify/features/details/presentation/widgets/common/placeholder_block.dart';

class ChipsPlaceholder extends StatelessWidget {
  const ChipsPlaceholder({super.key});

  @override
  Widget build(BuildContext context) => const SingleChildScrollView(
    scrollDirection: Axis.horizontal,
    physics: NeverScrollableScrollPhysics(),
    child: Row(
      children: [
        PlaceholderBlock(width: 96, height: 40),
        SizedBox(width: Space.sm),
        PlaceholderBlock(width: 96, height: 40),
        SizedBox(width: Space.sm),
        PlaceholderBlock(width: 96, height: 40),
      ],
    ),
  );
}
