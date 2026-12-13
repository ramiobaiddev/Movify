import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';

SliderThemeData _theme(BuildContext context) {
  final colors = context.colors;
  return SliderTheme.of(context).copyWith(
    activeTrackColor: colors.buttonPrimary,
    inactiveTrackColor: colors.surfaceDivider,
    thumbColor: colors.textOnImage,
    thumbShape: const RoundSliderThumbShape(
      enabledThumbRadius: 9,
      elevation: 3,
    ),
    rangeThumbShape: const RoundRangeSliderThumbShape(
      enabledThumbRadius: 9,
      elevation: 3,
    ),
    overlayColor: colors.buttonPrimary.withValues(alpha: 0.2),
    overlayShape: const RoundSliderOverlayShape(overlayRadius: 18),
    trackHeight: 6,
  );
}

class _TickLabels extends StatelessWidget {
  const _TickLabels(this.labels);

  final List<String> labels;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: Space.sm),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        for (final label in labels)
          Text(
            label,
            style: Theme.of(
              context,
            ).textTheme.labelSmall?.copyWith(color: context.colors.textPrimary),
          ),
      ],
    ),
  );
}

/// One-thumb slider. [value] null means "no filter" and sits at [min];
/// dragging back to [min] gives null again.
///
/// Glides smoothly when [value] jumps (e.g. preset or Reset tap) while staying
/// 1:1 during manual finger drags.
class SheetSlider extends StatefulWidget {
  const SheetSlider({
    super.key,
    required this.min,
    required this.max,
    required this.divisions,
    required this.value,
    required this.onChanged,
    required this.tickLabels,
    this.labelBuilder,
  });

  final double min;
  final double max;
  final int divisions;
  final double? value;
  final ValueChanged<double?> onChanged;
  final List<String> tickLabels;
  final String Function(double? value)? labelBuilder;

  @override
  State<SheetSlider> createState() => _SheetSliderState();
}

class _SheetSliderState extends State<SheetSlider> {
  bool _dragging = false;

  double? _snap(double raw) {
    if (raw <= widget.min) {
      return null;
    }
    final step = (widget.max - widget.min) / widget.divisions;
    return (raw / step).round() * step;
  }

  @override
  Widget build(BuildContext context) {
    final target = (widget.value ?? widget.min).clamp(widget.min, widget.max);
    final duration = _dragging
        ? Duration.zero
        : Motion.resolve(context, Motion.short);

    return Column(
      children: [
        SliderTheme(
          data: _theme(context),
          child: TweenAnimationBuilder<double>(
            tween: Tween<double>(end: target),
            duration: duration,
            curve: Motion.standard,
            builder: (context, animatedValue, _) => Slider(
              min: widget.min,
              max: widget.max,
              divisions: widget.divisions,
              value: animatedValue.clamp(widget.min, widget.max),
              label: widget.labelBuilder?.call(widget.value),
              onChangeStart: (_) => setState(() => _dragging = true),
              onChangeEnd: (_) => setState(() => _dragging = false),
              onChanged: (v) {
                final snapped = _snap(v);
                if (snapped != widget.value) {
                  HapticFeedback.selectionClick();
                }
                widget.onChanged(snapped);
              },
            ),
          ),
        ),
        _TickLabels(widget.tickLabels),
      ],
    );
  }
}

/// Two-thumb slider over whole numbers. null ends sit at [min] / [max].
class SheetRangeSlider extends StatelessWidget {
  const SheetRangeSlider({
    super.key,
    required this.min,
    required this.max,
    required this.divisions,
    required this.from,
    required this.to,
    required this.onChanged,
    required this.tickLabels,
  });

  final double min;
  final double max;
  final int divisions;
  final int? from;
  final int? to;
  final void Function(int from, int to) onChanged;
  final List<String> tickLabels;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      SliderTheme(
        data: _theme(context),
        child: RangeSlider(
          min: min,
          max: max,
          divisions: divisions,
          values: RangeValues(
            (from?.toDouble() ?? min).clamp(min, max),
            (to?.toDouble() ?? max).clamp(min, max),
          ),
          onChanged: (v) => onChanged(v.start.round(), v.end.round()),
        ),
      ),
      _TickLabels(tickLabels),
    ],
  );
}
