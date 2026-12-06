import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/shared/presentation/widgets/floating_bottom_bar/floating_bar_surface.dart';
import 'package:movify/shared/presentation/widgets/floating_bottom_bar/floating_bottom_bar_destination.dart';
import 'package:movify/shared/presentation/widgets/floating_bottom_bar/floating_bottom_bar_row.dart';

/// The bar on a phone: [wideFraction] of the screen at rest, and the compact
/// pill that hugs its tabs while [collapsed].
///
/// The compact width depends on the label of the selected tab, so it is read
/// from an unseen copy of the bar. The visible bar only ever gets a minimum
/// width to grow to, so a new label can never overflow mid-animation.
class FloatingPhoneBar extends StatefulWidget {
  const FloatingPhoneBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
    required this.destinations,
    required this.collapsed,
  });

  /// Share of the screen the bar takes while it is wide.
  static const wideFraction = 0.9;

  final int currentIndex;
  final ValueChanged<int> onTap;
  final List<FloatingBottomBarDestination> destinations;
  final bool collapsed;

  @override
  State<FloatingPhoneBar> createState() => _FloatingPhoneBarState();
}

class _FloatingPhoneBarState extends State<FloatingPhoneBar> {
  final _compactKey = GlobalKey();

  /// Width of the bar when it hugs its tabs, once measured.
  double? _compactWidth;

  void _measure() {
    final box = _compactKey.currentContext?.findRenderObject();
    if (!mounted || box is! RenderBox || !box.hasSize) {
      return;
    }
    final width = box.size.width;
    final known = _compactWidth;
    if (known == null || (known - width).abs() > 0.5) {
      setState(() => _compactWidth = width);
    }
  }

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) => _measure());

    final screenWidth = MediaQuery.widthOf(context);
    final wide = math.min(
      screenWidth * FloatingPhoneBar.wideFraction,
      screenWidth - Space.lg * 2,
    );
    final compact = _compactWidth;
    final row = FloatingBottomBarRow(
      currentIndex: widget.currentIndex,
      onTap: widget.onTap,
      destinations: widget.destinations,
      isTablet: false,
    );

    return Stack(
      alignment: Alignment.bottomCenter,
      // The bar's shadow reaches past its edges.
      clipBehavior: Clip.none,
      children: [
        Offstage(
          child: FloatingBarSurface(
            key: _compactKey,
            isTablet: false,
            child: FloatingBottomBarRow(
              currentIndex: widget.currentIndex,
              onTap: widget.onTap,
              destinations: widget.destinations,
              isTablet: false,
              animate: false,
            ),
          ),
        ),
        if (compact == null)
          // First frame: keeps the bar's height without showing a flash.
          IgnorePointer(
            child: Opacity(
              opacity: 0,
              child: FloatingBarSurface(isTablet: false, child: row),
            ),
          )
        else
          TweenAnimationBuilder<double>(
            tween: Tween(end: widget.collapsed ? compact : math.max(compact, wide)),
            duration: Motion.resolve(context, Motion.medium),
            curve: Motion.standard,
            builder: (context, minWidth, child) => FloatingBarSurface(
              key: const ValueKey('floating-bottom-bar'),
              isTablet: false,
              minWidth: minWidth,
              child: child!,
            ),
            child: row,
          ),
      ],
    );
  }
}
