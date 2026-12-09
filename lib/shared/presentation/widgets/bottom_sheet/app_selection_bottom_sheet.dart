import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/shared/presentation/widgets/bottom_sheet/app_bottom_sheet.dart';
import 'package:movify/shared/presentation/widgets/bottom_sheet/app_bottom_sheet_radio_tile.dart';

/// Single option model for [AppSelectionBottomSheet].
class AppSelectionOption<T> {
  final String label;
  final String? subtitle;
  final T value;
  final IconData? iconData;

  const AppSelectionOption(
    this.label,
    this.value, {
    this.subtitle,
    this.iconData,
  });
}

/// Generic selection bottom sheet for choosing from a list of options using radio tiles.
///
/// Long lists ([scrollable]) are built lazily, so a series with dozens of
/// seasons does not build every row when the sheet opens.
class AppSelectionBottomSheet<T> extends StatelessWidget {
  const AppSelectionBottomSheet({
    super.key,
    required this.options,
    required this.selectedValue,
    this.scrollable = false,
  });

  final List<AppSelectionOption<T>> options;
  final T selectedValue;
  final bool scrollable;

  static Future<T?> show<T>(
    BuildContext context, {
    required String title,
    required List<AppSelectionOption<T>> options,
    required T selectedValue,
    bool? isScrollable,
  }) {
    final scrollable = isScrollable ?? (options.length > 6);

    return AppBottomSheet.show<T>(
      context,
      title: title,
      isScrollable: scrollable,
      lazyList: scrollable,
      child: AppSelectionBottomSheet<T>(
        options: options,
        selectedValue: selectedValue,
        scrollable: scrollable,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (scrollable) {
      return ListView.separated(
        shrinkWrap: true,
        physics: const BouncingScrollPhysics(),
        itemCount: options.length,
        separatorBuilder: (_, _) => const SizedBox(height: Space.sm),
        itemBuilder: (context, index) {
          final option = options[index];
          return AppBottomSheetRadioTile(
            title: option.label,
            subtitle: option.subtitle,
            isSelected: selectedValue == option.value,
            iconData: option.iconData,
            onTap: () =>
                Navigator.of(context, rootNavigator: true).pop(option.value),
          );
        },
      );
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < options.length; i++) ...[
          AppBottomSheetRadioTile(
            title: options[i].label,
            subtitle: options[i].subtitle,
            isSelected: selectedValue == options[i].value,
            iconData: options[i].iconData,
            onTap: () => Navigator.of(
              context,
              rootNavigator: true,
            ).pop(options[i].value),
          ),
          if (i < options.length - 1) const SizedBox(height: Space.sm),
        ],
      ],
    );
  }
}
