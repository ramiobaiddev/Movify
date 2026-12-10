import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/tokens/app_colors.dart';
import 'package:movify/core/design_system/tokens/radii.dart';
import 'package:movify/shared/presentation/widgets/headers/header_circle.dart';

class HeaderCircleAction extends StatelessWidget {
  const HeaderCircleAction({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    label: label,
    child: Material(
      type: MaterialType.transparency,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(Radii.full),
        child: SizedBox.square(
          dimension: 48,
          child: Center(
            child: HeaderCircle(
              child: Icon(icon, size: 18, color: context.colors.textOnImage),
            ),
          ),
        ),
      ),
    ),
  );
}
