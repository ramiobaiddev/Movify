import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/shared/presentation/widgets/floating_bottom_bar/floating_bar_surface.dart';
import 'package:movify/shared/presentation/widgets/floating_bottom_bar/floating_bottom_bar_destination.dart';
import 'package:movify/shared/presentation/widgets/floating_bottom_bar/floating_bottom_bar_row.dart';

/// The bar at rest and while collapsed. On a phone it is [wideFraction] of the
/// screen wide; on a tablet it is [tabletFraction] of it, kept between
/// [tabletMinWidth] and [tabletMaxWidth]. While [collapsed] it is the compact
/// pill that hugs its tabs.
///
/// The compact width depends on the label of the selected tab, so it is read
/// from an unseen copy of the bar. The visible bar only ever gets a minimum
/// width to grow to, so a new label can never overflow mid-animation.
class FloatingCollapsingBar extends StatefulWidget {
  const FloatingCollapsingBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
    required this.destinations,
    required this.collapsed,
    required this.isTablet,
  });

  /// Share of a phone's screen the bar takes while it is wide.
  static const wideFraction = 0.9;

  /// Share of a tablet's screen the bar takes while it is wide, and the
  /// limits it stays within.
  static const tabletFraction = 0.58;
  static const tabletMinWidth = 500.0;
  static const tabletMaxWidth = 640.0;

  final int currentIndex;
  final ValueChanged<int> onTap;
  final List<FloatingBottomBarDestination> destinations;
  final bool collapsed;
  final bool isTablet;

  @override
  State<FloatingCollapsingBar> createState() => _FloatingCollapsingBarState();
}

class _FloatingCollapsingBarState extends State<FloatingCollapsingBar> {
  final _compactKey = GlobalKey();

  /// Width of the bar when it hugs its tabs, once measured.
  double? _compactWidth;

  @override
  void initState() {
    super.initState();
    _scheduleMeasure();
  }

  @override
  void didUpdateWidget(covariant FloatingCollapsingBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.currentIndex != widget.currentIndex ||
        oldWidget.isTablet != widget.isTablet ||
        oldWidget.destinations != widget.destinations) {
      _scheduleMeasure();
    }
  }

  void _scheduleMeasure() {
    WidgetsBinding.instance.addPostFrameCallback((_) => _measure());
  }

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
    final screenWidth = MediaQuery.widthOf(context);
    final wide = math.min(
      widget.isTablet
          ? (screenWidth * FloatingCollapsingBar.tabletFraction).clamp(
              FloatingCollapsingBar.tabletMinWidth,
              FloatingCollapsingBar.tabletMaxWidth,
            )
          : screenWidth * FloatingCollapsingBar.wideFraction,
      screenWidth - Space.lg * 2,
    );
    final compact = _compactWidth;
    final row = FloatingBottomBarRow(
      currentIndex: widget.currentIndex,
      onTap: widget.onTap,
      destinations: widget.destinations,
      isTablet: widget.isTablet,
    );

    return Stack(
      alignment: Alignment.bottomCenter,
      // The bar's shadow reaches past its edges.
      clipBehavior: Clip.none,
      children: [
        Offstage(
          child: FloatingBarSurface(
            key: _compactKey,
            isTablet: widget.isTablet,
            child: FloatingBottomBarRow(
              currentIndex: widget.currentIndex,
              onTap: widget.onTap,
              destinations: widget.destinations,
              isTablet: widget.isTablet,
              animate: false,
            ),
          ),
        ),
        if (compact == null)
          // First frame: keeps the bar's height without showing a flash.
          IgnorePointer(
            child: Opacity(
              opacity: 0,
              child: FloatingBarSurface(isTablet: widget.isTablet, child: row),
            ),
          )
        else
          TweenAnimationBuilder<double>(
            tween: Tween(end: widget.collapsed ? compact : math.max(compact, wide)),
            duration: Motion.resolve(context, Motion.medium),
            curve: Motion.standard,
            builder: (context, minWidth, child) => FloatingBarSurface(
              key: const ValueKey('floating-bottom-bar'),
              isTablet: widget.isTablet,
              minWidth: minWidth,
              child: child!,
            ),
            child: row,
          ),
      ],
    );
  }
}
