import 'package:flutter/material.dart';
import 'package:movify/core/design_system/design_system.dart';

/// The dark stadium the floating bar's items sit in. Give it a [width] for a
/// fixed size, or a [minWidth] to hug its items but never be narrower.
class FloatingBarSurface extends StatelessWidget {
  const FloatingBarSurface({
    super.key,
    required this.isTablet,
    required this.child,
    this.width,
    this.minWidth,
  });

  final bool isTablet;
  final double? width;
  final double? minWidth;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Container(
      width: width,
      constraints: minWidth == null ? null : BoxConstraints(minWidth: minWidth!),
      padding: EdgeInsets.symmetric(
        horizontal: isTablet ? Space.lg : Space.md,
        vertical: isTablet ? Space.md : Space.sm,
      ),
      decoration: BoxDecoration(
        color: colors.surfaceBottomSheet,
        borderRadius: BorderRadius.circular(99),
        border: Border.all(color: colors.surfaceDivider.withValues(alpha: 0.4)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.45),
            blurRadius: 20,
            spreadRadius: 2,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: child,
    );
  }
}
