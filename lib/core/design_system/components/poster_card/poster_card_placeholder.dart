import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';

class PosterCardPlaceholder extends StatelessWidget {
  const PosterCardPlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return ColoredBox(
      color: colors.surfacePlaceholderImage,
      child: Center(
        child: Icon(
          Icons.broken_image_rounded,
          color: colors.iconSecondary,
          size: 28,
        ),
      ),
    );
  }
}
