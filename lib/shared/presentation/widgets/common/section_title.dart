import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';

/// Bold title above a section of a screen. With [onTap], a forward chevron
/// follows the text and tapping opens the full list.
class SectionTitle extends StatelessWidget {
  const SectionTitle(
    this.text, {
    super.key,
    this.onTap,
    this.style,
    this.semanticLabel,
  });

  final String text;
  final VoidCallback? onTap;
  final TextStyle? style;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final baseStyle = style ?? Theme.of(context).textTheme.headlineSmall;
    final title = Text(
      text,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: baseStyle?.copyWith(color: colors.textPrimary),
    );
    if (onTap == null) {
      return title;
    }

    return Semantics(
      button: true,
      label: semanticLabel ?? text,
      child: PressFeedback(
        onTap: onTap,
        pressedOpacity: 0.6,
        alignment: AlignmentDirectional.centerStart,
        haptic: true,
        minHeight: 44,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Flexible(child: title),
            const SizedBox(width: Space.sm),
            ExcludeSemantics(
              child: Icon(
                Icons.arrow_forward_ios_rounded,
                size: 16,
                color: colors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
