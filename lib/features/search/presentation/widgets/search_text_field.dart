import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/l10n/app_localizations.dart';

/// Search input field following Figma styling with pure design tokens.
class SearchTextField extends StatelessWidget {
  const SearchTextField({
    super.key,
    required this.controller,
    required this.onChanged,
    required this.onClear,
    this.onSubmitted,
    this.hintText,
    this.autofocus = false,
  });

  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final VoidCallback onClear;
  final ValueChanged<String>? onSubmitted;
  final String? hintText;
  final bool autofocus;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final l10n = AppLocalizations.of(context)!;
    final textTheme = Theme.of(context).textTheme;

    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 48),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: colors.surfaceBottomSheet,
          borderRadius: BorderRadius.circular(Radii.lg),
          border: Border.all(
            color: colors.surfaceDivider.withValues(alpha: 0.15),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: Space.md),
          child: Row(
            children: [
              Icon(
                Icons.search_rounded,
                color: colors.iconContrast,
                size: 22,
              ),
              const SizedBox(width: Space.sm),
              Expanded(
                child: TextField(
                  controller: controller,
                  autofocus: autofocus,
                  textInputAction: TextInputAction.search,
                  style: textTheme.bodyMedium?.copyWith(
                    color: colors.textPrimary,
                  ),
                  cursorColor: colors.primaryDefault,
                  decoration: InputDecoration(
                    hintText: hintText ?? l10n.searchAllHint,
                    hintMaxLines: 1,
                    hintStyle: textTheme.bodyMedium?.copyWith(
                      color: colors.textContrast,
                    ),
                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: const EdgeInsets.symmetric(
                      vertical: Space.md,
                    ),
                  ),
                  onChanged: onChanged,
                  onSubmitted: onSubmitted,
                  onTapOutside: (_) => FocusScope.of(context).unfocus(),
                ),
              ),
              _ClearButton(
                controller: controller,
                onClear: () {
                  controller.clear();
                  onClear();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ClearButton extends StatelessWidget {
  const _ClearButton({required this.controller, required this.onClear});

  final TextEditingController controller;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) =>
      ValueListenableBuilder<TextEditingValue>(
        valueListenable: controller,
        builder: (context, value, _) {
          if (value.text.isEmpty) {
            return const SizedBox.shrink();
          }
          return IconButton(
            tooltip: AppLocalizations.of(context)!.clear,
            icon: Icon(
              Icons.close_rounded,
              color: context.colors.iconSecondary,
              size: 20,
            ),
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
            onPressed: onClear,
          );
        },
      );
}
