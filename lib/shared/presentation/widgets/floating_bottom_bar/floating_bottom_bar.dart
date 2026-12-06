import 'package:flutter/material.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/shared/presentation/widgets/floating_bottom_bar/floating_bar_surface.dart';
import 'package:movify/shared/presentation/widgets/floating_bottom_bar/floating_bottom_bar_destination.dart';
import 'package:movify/shared/presentation/widgets/floating_bottom_bar/floating_bottom_bar_row.dart';
import 'package:movify/shared/presentation/widgets/floating_bottom_bar/floating_phone_bar.dart';
import 'package:movify/shared/presentation/widgets/layout/size_config.dart';

export 'package:movify/shared/presentation/widgets/floating_bottom_bar/floating_bottom_bar_destination.dart';

/// Floating stadium pill navigation bar matching Figma node 827:8542.
/// - Dark stadium container (#14151a) with radius 99px.
/// - Centers horizontally and floats above content.
/// - On a phone it is wide (90% of the screen) at rest and shrinks to the
///   compact pill while [collapsed], which the app sets as the user scrolls.
///   A tablet keeps one fixed width.
class FloatingBottomBar extends StatelessWidget {
  const FloatingBottomBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
    required this.destinations,
    this.collapsed = false,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;
  final List<FloatingBottomBarDestination> destinations;
  final bool collapsed;

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.paddingOf(context).bottom;
    final screenWidth = MediaQuery.widthOf(context);
    final isTablet = screenWidth >= SizeConfig.tablet;

    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsets.only(
          bottom: bottomInset > 0 ? Space.sm : (isTablet ? Space.lg : Space.md),
          left: Space.lg,
          right: Space.lg,
        ),
        child: Align(
          alignment: Alignment.bottomCenter,
          heightFactor: 1.0,
          child: isTablet
              ? FloatingBarSurface(
                  isTablet: true,
                  width: (screenWidth * 0.58).clamp(500.0, 640.0),
                  child: FloatingBottomBarRow(
                    currentIndex: currentIndex,
                    onTap: onTap,
                    destinations: destinations,
                    isTablet: true,
                  ),
                )
              : FloatingPhoneBar(
                  currentIndex: currentIndex,
                  onTap: onTap,
                  destinations: destinations,
                  collapsed: collapsed,
                ),
        ),
      ),
    );
  }
}
