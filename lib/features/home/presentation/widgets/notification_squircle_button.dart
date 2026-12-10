import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/components/count_badge.dart';
import 'package:movify/core/design_system/tokens/app_colors.dart';
import 'package:movify/core/design_system/tokens/motion.dart';
import 'package:movify/core/design_system/tokens/radii.dart';
import 'package:movify/l10n/app_localizations.dart';

/// The Home bell. The number on it pops whenever it changes, and the bell
/// swings once each time [ringTick] goes up.
class NotificationSquircleButton extends StatefulWidget {
  const NotificationSquircleButton({
    super.key,
    required this.onTap,
    this.unreadCount = 0,
    this.ringTick = 0,
  });

  final VoidCallback? onTap;

  /// Shown as a number on the bell; nothing when 0.
  final int unreadCount;

  /// Raise it to ring the bell once. Nothing rings when the system asks for
  /// reduced motion.
  final int ringTick;

  @override
  State<NotificationSquircleButton> createState() =>
      _NotificationSquircleButtonState();
}

class _NotificationSquircleButtonState extends State<NotificationSquircleButton>
    with SingleTickerProviderStateMixin {
  /// Each swing is smaller than the last, then the bell rests.
  static const _swings = <double>[0, 1, -0.85, 0.6, -0.35, 0.12, 0];

  late final AnimationController _ring = AnimationController(vsync: this);

  late final Animation<double> _angle = TweenSequence<double>([
    for (var i = 0; i < _swings.length - 1; i++)
      TweenSequenceItem(
        tween: Tween<double>(
          begin: _swings[i] * Motion.ringAngle,
          end: _swings[i + 1] * Motion.ringAngle,
        ).chain(CurveTween(curve: Curves.easeInOut)),
        weight: 1,
      ),
  ]).animate(_ring);

  @override
  void didUpdateWidget(NotificationSquircleButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.ringTick != oldWidget.ringTick) {
      final duration = Motion.resolve(context, Motion.ring);
      if (duration > Duration.zero) {
        _ring
          ..duration = duration
          ..forward(from: 0);
      }
    }
  }

  @override
  void dispose() {
    _ring.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final l10n = AppLocalizations.of(context)!;
    final semanticLabel = widget.unreadCount > 0
        ? '${l10n.notifications} (${widget.unreadCount})'
        : l10n.notifications;

    return Semantics(
      button: true,
      label: semanticLabel,
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: widget.onTap,
          borderRadius: BorderRadius.circular(Radii.lg),
          child: Ink(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: colors.surfaceContainerTonal,
              borderRadius: BorderRadius.circular(Radii.lg),
              border: Border.all(
                color: colors.surfaceDivider.withValues(alpha: 0.5),
              ),
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                AnimatedBuilder(
                  animation: _angle,
                  builder: (context, bell) => Transform.rotate(
                    key: const ValueKey('bell-swing'),
                    angle: _angle.value,
                    alignment: Alignment.topCenter,
                    child: bell,
                  ),
                  child: Icon(
                    Icons.notifications_none_rounded,
                    color: colors.iconPrimary,
                    size: 24,
                  ),
                ),
                if (widget.unreadCount > 0)
                  PositionedDirectional(
                    top: 4,
                    end: 4,
                    // A new key restarts the pop for every new number.
                    child: TweenAnimationBuilder<double>(
                      key: ValueKey(widget.unreadCount),
                      tween: Tween(begin: 0.6, end: 1),
                      duration: Motion.resolve(context, Motion.medium),
                      curve: Motion.spring,
                      builder: (context, scale, badge) =>
                          Transform.scale(scale: scale, child: badge),
                      child: CountBadge(count: widget.unreadCount),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
