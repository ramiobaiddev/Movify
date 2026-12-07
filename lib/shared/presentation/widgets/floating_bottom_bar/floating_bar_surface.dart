import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';

/// The dark stadium the floating bar's items sit in. It hugs its items, but
/// is never narrower than [minWidth].
class FloatingBarSurface extends StatelessWidget {
  const FloatingBarSurface({
    super.key,
    required this.isTablet,
    required this.child,
    this.minWidth,
  });

  final bool isTablet;
  final double? minWidth;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Container(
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
