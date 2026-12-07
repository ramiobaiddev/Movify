import 'package:material_ui/material_ui.dart';

void showSnackBar(
  BuildContext context, {
  required Color color,
  required String text,
}) {
  ScaffoldMessenger.of(
    context,
  ).showSnackBar(SnackBar(backgroundColor: color, content: Text(text)));
}
