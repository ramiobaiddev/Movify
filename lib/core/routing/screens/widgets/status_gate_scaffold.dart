import 'package:flutter/material.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/core/routing/screens/widgets/status_gate_body.dart';

/// Full-screen blocking gate for maintenance and force-update. It is always
/// dark, in light mode too, so both states look the same for everyone.
///
/// Put a picture behind everything with [background] (it covers the top part
/// of the screen) or above the copy with [illustration]. [pinCopyToBottom]
/// keeps the copy and the button together at the foot of the screen; without
/// it the copy follows the picture and the button sits at the foot.
class StatusGateScaffold extends StatelessWidget {
  const StatusGateScaffold({
    super.key,
    required this.title,
    required this.message,
    required this.actionLabel,
    required this.onAction,
    this.background,
    this.illustration,
    this.details,
    this.pinCopyToBottom = false,
    this.centered = false,
    this.actionLoading = false,
  });

  final String title;
  final String message;
  final String actionLabel;
  final VoidCallback onAction;
  final Widget? background;
  final Widget? illustration;

  /// Sits between the title and the message, e.g. a version diff.
  final Widget? details;
  final bool pinCopyToBottom;

  /// Centre the column on wide screens, not left-align it.
  final bool centered;
  final bool actionLoading;

  @override
  Widget build(BuildContext context) {
    final theme = MovifyTheme.dark(textScale: TextScale.of(context));

    return Theme(
      data: theme,
      child: Scaffold(
        backgroundColor: theme.extension<AppColors>()!.surfacePrimary,
        body: Stack(
          children: [
            if (background != null)
              Positioned.fill(
                child: FractionallySizedBox(
                  heightFactor: 0.7,
                  alignment: Alignment.topCenter,
                  child: background,
                ),
              ),
            SafeArea(
              child: StatusGateBody(
                title: title,
                message: message,
                actionLabel: actionLabel,
                onAction: onAction,
                illustration: illustration,
                details: details,
                pinCopyToBottom: pinCopyToBottom,
                centered: centered,
                actionLoading: actionLoading,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
