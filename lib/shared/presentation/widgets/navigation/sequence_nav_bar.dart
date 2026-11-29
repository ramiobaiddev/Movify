import 'package:flutter/material.dart';
import 'package:movify/core/design_system/design_system.dart';

/// Bottom bar to step through a sequence: a wide picker button on the left and
/// compact previous/next stepper buttons on the right.
///
/// A stepper is greyed out and ignores taps when its callback is null.
class SequenceNavBar extends StatelessWidget {
  const SequenceNavBar({
    super.key,
    required this.centerLabel,
    required this.onCenter,
    this.previousLabel = 'Previous',
    this.onPrevious,
    required this.nextLabel,
    this.onNext,
  });

  static const double _buttonHeight = 48;
  static const double _unavailableOpacity = 0.42;

  final String centerLabel;
  final VoidCallback onCenter;
  final String previousLabel;
  final VoidCallback? onPrevious;
  final String nextLabel;
  final VoidCallback? onNext;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.surfaceBottomSheet,
        border: Border(
          top: BorderSide(color: colors.surfaceDivider, width: 1),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: Space.lg,
            vertical: Space.md,
          ),
          child: Row(
            children: [
              Expanded(
                child: _PickerButton(label: centerLabel, onTap: onCenter),
              ),
              const SizedBox(width: Space.sm),
              _StepperButton(
                icon: Icons.chevron_left_rounded,
                label: previousLabel,
                onTap: onPrevious,
              ),
              const SizedBox(width: Space.sm),
              _StepperButton(
                icon: Icons.chevron_right_rounded,
                label: nextLabel,
                onTap: onNext,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PickerButton extends StatelessWidget {
  const _PickerButton({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Semantics(
      button: true,
      label: label,
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: colors.primaryDefault,
            borderRadius: BorderRadius.circular(Radii.lg),
          ),
          child: SizedBox(
            height: SequenceNavBar._buttonHeight,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: Space.lg),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.menu_rounded, size: 18, color: colors.iconPrimary),
                  const SizedBox(width: Space.sm),
                  Flexible(
                    child: Text(
                      label,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        color: colors.iconPrimary,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _StepperButton extends StatelessWidget {
  const _StepperButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Semantics(
      button: true,
      enabled: onTap != null,
      label: label,
      child: Opacity(
        opacity: onTap == null ? SequenceNavBar._unavailableOpacity : 1,
        child: GestureDetector(
          onTap: onTap,
          behavior: HitTestBehavior.opaque,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: colors.surfaceGenre,
              borderRadius: BorderRadius.circular(Radii.lg),
            ),
            child: SizedBox.square(
              dimension: SequenceNavBar._buttonHeight,
              child: Icon(icon, size: 24, color: colors.iconPrimary),
            ),
          ),
        ),
      ),
    );
  }
}
