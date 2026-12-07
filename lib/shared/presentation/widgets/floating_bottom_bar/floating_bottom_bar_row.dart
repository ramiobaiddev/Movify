import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/shared/presentation/widgets/floating_bottom_bar/floating_bottom_bar_destination.dart';
import 'package:movify/shared/presentation/widgets/floating_bottom_bar/floating_nav_item.dart';

/// The tabs of the floating bar. They hug each other until the bar is given
/// more room, then spread out: on a phone with the first and last at the
/// edges, on a tablet spaced evenly.
class FloatingBottomBarRow extends StatelessWidget {
  const FloatingBottomBarRow({
    super.key,
    required this.currentIndex,
    required this.onTap,
    required this.destinations,
    required this.isTablet,
    this.animate = true,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;
  final List<FloatingBottomBarDestination> destinations;
  final bool isTablet;
  final bool animate;

  @override
  Widget build(BuildContext context) {
    final items = [
      for (var i = 0; i < destinations.length; i++)
        FloatingNavItem(
          isSelected: currentIndex == i,
          selectedIcon: destinations[i].selectedIcon,
          unselectedIcon: destinations[i].unselectedIcon,
          label: destinations[i].label,
          isTablet: isTablet,
          animate: animate,
          onTap: () => onTap(i),
        ),
    ];

    if (isTablet) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          for (final item in items)
            Padding(padding: const EdgeInsets.symmetric(horizontal: 6), child: item),
        ],
      );
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      spacing: Space.sm,
      children: items,
    );
  }
}
