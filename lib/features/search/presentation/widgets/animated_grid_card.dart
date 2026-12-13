import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/shared/presentation/widgets/layout/poster_grid_layout.dart';

/// Animates both initial staggered pop-in and smooth FLIP gliding when an
/// existing item moves to a new grid index (e.g. `"bat"` -> `"batman"`).
class AnimatedGridCard extends StatefulWidget {
  const AnimatedGridCard({
    super.key,
    required this.index,
    required this.layout,
    required this.child,
    this.enterDuration = const Duration(milliseconds: 340),
    this.staggerStep = const Duration(milliseconds: 40),
    this.reorderDuration = const Duration(milliseconds: 420),
  });

  final int index;
  final PosterGridLayout layout;
  final Widget child;

  /// Base duration for a card's initial pop-in.
  final Duration enterDuration;

  /// Extra delay per index for the staggered initial entrance.
  final Duration staggerStep;

  /// Duration when an existing card glides to a new grid position.
  final Duration reorderDuration;

  @override
  State<AnimatedGridCard> createState() => _AnimatedGridCardState();
}

class _AnimatedGridCardState extends State<AnimatedGridCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final CurvedAnimation _curved;
  Offset _fromOffset = const Offset(0, 28);
  double _fromScale = 0.92;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.enterDuration + (widget.staggerStep * widget.index),
    );
    _curved = CurvedAnimation(parent: _controller, curve: Curves.easeOutBack);
    _controller.forward();
  }

  @override
  void didUpdateWidget(covariant AnimatedGridCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.index != widget.index) {
      final cols = widget.layout.columns;
      final oldCol = oldWidget.index % cols;
      final oldRow = oldWidget.index ~/ cols;
      final newCol = widget.index % cols;
      final newRow = widget.index ~/ cols;

      final stepX = widget.layout.cardWidth + Space.md;
      final stepY = widget.layout.cardHeight + Space.lg;

      _fromOffset = Offset(
        (oldCol - newCol) * stepX,
        (oldRow - newRow) * stepY,
      );
      _fromScale = 1.0;
      _controller.duration = widget.reorderDuration;
      _controller.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _curved.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: _curved,
    builder: (context, child) {
      final t = _curved.value;
      final offset = Offset.lerp(_fromOffset, Offset.zero, t)!;
      final scale = _fromScale + (1.0 - _fromScale) * t;

      return Transform.translate(
        offset: offset,
        child: Transform.scale(scale: scale, child: child),
      );
    },
    child: widget.child,
  );
}
