import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/constants/constant.dart';
import 'package:movify/core/design_system/tokens/app_colors.dart';
import 'package:movify/shared/presentation/utils/show_snack_bar.dart';
import 'package:url_launcher/url_launcher.dart';

Future<void> launchFeedbackEmail(BuildContext context) async {
  final messenger = ScaffoldMessenger.of(context);
  final colors = context.colors;
  final textTheme = Theme.of(context).textTheme;
  final uri = Uri(scheme: 'mailto', path: Constants.supportEmail);

  var launched = false;
  try {
    launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
  } on PlatformException {
    launched = false;
  }

  if (!launched) {
    await Clipboard.setData(const ClipboardData(text: Constants.supportEmail));
    showSnackBarOn(
      messenger,
      colors: colors,
      textTheme: textTheme,
      text: 'No email app found. Copied ${Constants.supportEmail}',
    );
  }
}
