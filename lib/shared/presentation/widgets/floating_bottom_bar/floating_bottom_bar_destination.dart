import 'package:flutter/widgets.dart';

class FloatingBottomBarDestination {
  const FloatingBottomBarDestination({
    required this.label,
    required this.selectedIcon,
    required this.unselectedIcon,
  });

  final String label;
  final IconData selectedIcon;
  final IconData unselectedIcon;
}
