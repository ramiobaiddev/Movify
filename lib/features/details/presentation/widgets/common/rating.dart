import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/tokens/app_colors.dart';
import 'package:movify/core/design_system/tokens/spacing.dart';

class Rating extends StatelessWidget {
  const Rating({super.key, required this.rating});

  final double rating;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.star_rounded, size: 24, color: colors.statusWarning),
        const SizedBox(width: Space.xsm),
        Text(
          rating.toStringAsFixed(1),
          style: Theme.of(context).textTheme.bodyLarge,
        ),
      ],
    );
  }
}
