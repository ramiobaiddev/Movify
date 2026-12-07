import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/shared/presentation/widgets/navigation/picker_button.dart';
import 'package:movify/shared/presentation/widgets/navigation/stepper_button.dart';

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
        border: Border(top: BorderSide(color: colors.surfaceDivider)),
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
                child: PickerButton(label: centerLabel, onTap: onCenter),
              ),
              const SizedBox(width: Space.sm),
              StepperButton(
                icon: Icons.chevron_left_rounded,
                label: previousLabel,
                onTap: onPrevious,
              ),
              const SizedBox(width: Space.sm),
              StepperButton(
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
