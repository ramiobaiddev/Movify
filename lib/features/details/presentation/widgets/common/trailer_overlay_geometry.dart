import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/features/details/presentation/cubits/trailer_player_cubit/trailer_player_state.dart';
import 'package:movify/shared/presentation/widgets/layout/size_config.dart';

/// Layout math and responsive sizing for [TrailerOverlay].
abstract final class TrailerOverlayGeometry {
  static const double miniChromeHeight = 32;
  static const double bottomBarClearance = 96;
  static const double dismissVelocity = 700;
  static const double edgeDismissMargin = 24;

  static double miniWidthFor(double screenWidth) =>
      screenWidth >= SizeConfig.tablet
      ? (screenWidth * 0.34).clamp(320, 400)
      : 220.0;

  static double expandedWidthFor(Size size, EdgeInsets padding) {
    final availableWidth = math.max(0.0, size.width - padding.horizontal);
    final availableHeight = math.max(0.0, size.height - padding.vertical);
    final widthCap = availableWidth >= SizeConfig.tablet
        ? math.min(availableWidth * 0.85, 760.0)
        : availableWidth;
    // Keep room for the top action buttons and bottom title in landscape.
    final heightCapWidth = availableHeight * 0.72 * 16 / 9;
    return math.min(widthCap, heightCapWidth);
  }

  static double miniHeightFor(double miniWidth) =>
      miniChromeHeight + miniWidth * 9 / 16;

  static Offset cornerOffset({
    required MiniCorner corner,
    required Size size,
    required EdgeInsets padding,
    required double miniWidth,
    required double miniHeight,
  }) {
    final isLeft =
        corner == MiniCorner.topLeft || corner == MiniCorner.bottomLeft;
    final isTop = corner == MiniCorner.topLeft || corner == MiniCorner.topRight;

    final left = isLeft
        ? padding.left + Space.md
        : size.width - padding.right - Space.md - miniWidth;
    final top = isTop
        ? padding.top + Space.md
        : size.height - padding.bottom - bottomBarClearance - miniHeight;

    return Offset(left, top);
  }

  static MiniCorner nearestCorner(Offset center, Size size) {
    final isLeft = center.dx < size.width / 2;
    final isTop = center.dy < size.height / 2;
    return switch ((isTop, isLeft)) {
      (true, true) => MiniCorner.topLeft,
      (true, false) => MiniCorner.topRight,
      (false, true) => MiniCorner.bottomLeft,
      (false, false) => MiniCorner.bottomRight,
    };
  }
}
