import 'package:flutter/material.dart';
import 'package:movify/core/design_system/design_system.dart';

/// An empty place on a shelf: a dashed rounded outline.
class DashedSlot extends StatelessWidget {
  const DashedSlot({
    super.key,
    this.aspectRatio = 104 / 150,
    this.opacity = 0.28,
  });

  final double aspectRatio;

  /// Opacity of the dashes.
  final double opacity;

  @override
  Widget build(BuildContext context) => AspectRatio(
    aspectRatio: aspectRatio,
    child: CustomPaint(
      painter: _DashedOutline(
        color: context.colors.textOnImage.withValues(alpha: opacity),
        radius: Radii.lg,
      ),
    ),
  );
}

class _DashedOutline extends CustomPainter {
  const _DashedOutline({required this.color, required this.radius});

  final Color color;
  final double radius;

  static const _dash = 6.0;
  static const _gap = 6.0;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;
    final outline = Path()
      ..addRRect(
        RRect.fromRectAndRadius(
          Offset.zero & size,
          Radius.circular(radius),
        ),
      );
    for (final metric in outline.computeMetrics()) {
      for (var at = 0.0; at < metric.length; at += _dash + _gap) {
        canvas.drawPath(metric.extractPath(at, at + _dash), paint);
      }
    }
  }

  @override
  bool shouldRepaint(_DashedOutline old) =>
      old.color != color || old.radius != radius;
}
