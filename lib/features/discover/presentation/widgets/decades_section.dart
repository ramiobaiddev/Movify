import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/features/discover/presentation/widgets/decade_stop.dart';
import 'package:movify/shared/presentation/widgets/common/section_title.dart';

/// "Travel Through Time": a horizontal ruler of decades, newest first. Tapping
/// a decade opens it; the current decade is marked as "now".
class DecadesSection extends StatelessWidget {
  const DecadesSection({
    super.key,
    required this.decades,
    required this.onTap,
  });

  final List<int> decades;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const SectionTitle('Travel Through Time'),
      const SizedBox(height: Space.sm),
      Text(
        'Pick a decade',
        style: Theme.of(
          context,
        ).textTheme.bodyMedium?.copyWith(color: context.colors.textContrast),
      ),
      const SizedBox(height: Space.lg),
      SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        child: Row(
          children: [
            for (var i = 0; i < decades.length; i++)
              DecadeStop(
                decade: decades[i],
                isNow: i == 0,
                onTap: () => onTap(i),
              ),
          ],
        ),
      ),
    ],
  );
}
