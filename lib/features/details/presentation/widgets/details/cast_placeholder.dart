import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/tokens/spacing.dart';
import 'package:movify/features/details/presentation/widgets/common/placeholder_block.dart';

class CastPlaceholder extends StatelessWidget {
  const CastPlaceholder({super.key});

  @override
  Widget build(BuildContext context) => const SingleChildScrollView(
    scrollDirection: Axis.horizontal,
    physics: NeverScrollableScrollPhysics(),
    child: Row(
      children: [
        PlaceholderBlock(width: 80, height: 80),
        SizedBox(width: Space.md),
        PlaceholderBlock(width: 80, height: 80),
        SizedBox(width: Space.md),
        PlaceholderBlock(width: 80, height: 80),
        SizedBox(width: Space.md),
        PlaceholderBlock(width: 80, height: 80),
      ],
    ),
  );
}
