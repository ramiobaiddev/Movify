import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/features/discover/presentation/widgets/decade_ruler_painter.dart';

/// One decade on the "Travel Through Time" ruler: big numeral, its years and
/// its stretch of ruler. Tapping opens that decade.
class DecadeStop extends StatelessWidget {
  const DecadeStop({
    super.key,
    required this.decade,
    required this.isNow,
    required this.onTap,
  });

  static const width = 126.0;

  /// First year of the decade, e.g. 1990.
  final int decade;

  /// The current decade, marked on the ruler as "you are here".
  final bool isNow;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final text = Theme.of(context).textTheme;
    final numeral = '${(decade % 100).toString().padLeft(2, '0')}s';
    final years = isNow ? '$decade – Now' : '$decade – ${decade + 9}';

    return Semantics(
      button: true,
      label: '${decade}s',
      excludeSemantics: true,
      child: PressFeedback(
        onTap: onTap,
        child: SizedBox(
          width: width,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                numeral,
                style: text.displayLarge?.copyWith(
                  color: isNow ? colors.primary300 : colors.textContrast,
                ),
              ),
              Text(
                years,
                style: text.bodySmall?.copyWith(color: colors.textContrast),
              ),
              const SizedBox(height: Space.lg),
              CustomPaint(
                size: const Size(width, DecadeRulerPainter.height),
                painter: DecadeRulerPainter(
                  lineColor: colors.surfaceDivider,
                  tickColor: colors.textContrast,
                  accentColor: colors.primary300,
                  isNow: isNow,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
