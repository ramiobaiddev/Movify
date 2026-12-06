import 'package:flutter/material.dart';
import 'package:movify/core/design_system/design_system.dart';

/// The scrolling column of a [StatusGateScaffold]. It fills the screen when
/// the copy is short and scrolls when large text makes it long.
class StatusGateBody extends StatelessWidget {
  const StatusGateBody({
    super.key,
    required this.title,
    required this.message,
    required this.actionLabel,
    required this.onAction,
    required this.pinCopyToBottom,
    required this.centered,
    required this.actionLoading,
    this.illustration,
    this.details,
  });

  /// Widest the copy and the button grow on a tablet.
  static const maxCopyWidth = 560.0;
  static const maxButtonWidth = 380.0;

  final String title;
  final String message;
  final String actionLabel;
  final VoidCallback onAction;
  final bool pinCopyToBottom;
  final bool centered;
  final bool actionLoading;
  final Widget? illustration;
  final Widget? details;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final colors = context.colors;
    final wide = MediaQuery.widthOf(context) >= 600;

    return CustomScrollView(
      slivers: [
        SliverFillRemaining(
          hasScrollBody: false,
          child: Align(
            alignment: centered
                ? AlignmentDirectional.topCenter
                : AlignmentDirectional.topStart,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: maxCopyWidth),
              child: Padding(
                padding: EdgeInsets.fromLTRB(
                  wide ? Space.x4xl + Space.x2xl : Space.x2xl,
                  Space.x2xl,
                  wide ? Space.x4xl + Space.x2xl : Space.x2xl,
                  Space.x3xl,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ?illustration,
                    if (pinCopyToBottom)
                      const Spacer()
                    else
                      const SizedBox(height: Space.x4xl),
                    Entrance(
                      child: Text(
                        title,
                        style: text.displayMedium?.copyWith(
                          color: colors.textPrimary,
                        ),
                      ),
                    ),
                    if (details != null) ...[
                      const SizedBox(height: Space.lg),
                      Entrance(index: 1, child: details!),
                    ],
                    const SizedBox(height: Space.lg),
                    Entrance(
                      index: 2,
                      child: Text(
                        message,
                        style: text.bodyLarge?.copyWith(
                          color: colors.textSecondary,
                        ),
                      ),
                    ),
                    if (pinCopyToBottom)
                      const SizedBox(height: Space.x3xl)
                    else
                      const Spacer(),
                    Entrance(
                      index: 3,
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(
                          maxWidth: maxButtonWidth,
                        ),
                        child: AppButton(
                          label: actionLabel,
                          loading: actionLoading,
                          onPressed: onAction,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
