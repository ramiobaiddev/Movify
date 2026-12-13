import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/tokens/app_colors.dart';
import 'package:movify/core/design_system/tokens/radii.dart';
import 'package:movify/features/home/presentation/widgets/stacked_cards_carousel/orbit_utlis.dart';

class SkeletonDeckCard extends StatelessWidget {
  const SkeletonDeckCard({super.key, required this.slot, required this.width});

  final int slot;
  final double width;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final scale = slotScale(slot, width);
    final isCenter = slot == 0;

    return Transform.translate(
      offset: Offset(slotX(slot, width), slotY(slot, width)),
      child: Transform.rotate(
        angle: slotRotation(slot),
        child: Transform.scale(
          scale: scale,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: isCenter
                  ? colors.surfaceContainerTonal
                  : colors.surfaceContainerTonal.withValues(alpha: 0.7),
              borderRadius: BorderRadius.circular(Radii.lg),
              border: Border.all(
                color: colors.surfaceDivider.withValues(alpha: 0.4),
              ),
            ),
            child: const SizedBox(width: 196, height: 295),
          ),
        ),
      ),
    );
  }
}
