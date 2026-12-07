import 'package:material_ui/material_ui.dart';

/// One decade of the ruler: a baseline with a tall tick at the start and a
/// small tick for each following year. The "now" decade gets an accent tick
/// and a dot under it.
class DecadeRulerPainter extends CustomPainter {
  const DecadeRulerPainter({
    required this.lineColor,
    required this.tickColor,
    required this.accentColor,
    required this.isNow,
  });

  static const height = 32.0;
  static const _baseline = 16.0;
  static const _decadeTick = 16.0;
  static const _yearTick = 7.0;
  static const _dotRadius = 5.0;

  final Color lineColor;
  final Color tickColor;
  final Color accentColor;
  final bool isNow;

  @override
  void paint(Canvas canvas, Size size) {
    final line = Paint()
      ..color = lineColor
      ..strokeWidth = 1;
    canvas.drawLine(
      const Offset(0, _baseline),
      Offset(size.width, _baseline),
      line,
    );

    for (var year = 0; year < 10; year++) {
      final x = year * size.width / 10 + 0.5;
      final isDecade = year == 0;
      final paint = isDecade
          ? (Paint()
              ..color = isNow ? accentColor : tickColor
              ..strokeWidth = 1)
          : line;
      canvas.drawLine(
        Offset(x, _baseline - (isDecade ? _decadeTick : _yearTick)),
        Offset(x, _baseline),
        paint,
      );
    }

    if (isNow) {
      canvas.drawCircle(
        const Offset(0.5, _baseline + 2 * _dotRadius),
        _dotRadius,
        Paint()..color = accentColor,
      );
    }
  }

  @override
  bool shouldRepaint(DecadeRulerPainter old) =>
      old.lineColor != lineColor ||
      old.tickColor != tickColor ||
      old.accentColor != accentColor ||
      old.isNow != isNow;
}
