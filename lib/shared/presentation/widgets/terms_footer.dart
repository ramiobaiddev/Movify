import 'package:flutter/material.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/core/utils/app_logger.dart';
import 'package:url_launcher/url_launcher.dart';

/// "By continuing, you agree to our Terms and Privacy Policy", both linked.
class TermsFooter extends StatelessWidget {
  const TermsFooter({super.key});

  static const _terms =
      'https://sites.google.com/view/movifytermsandconditions/home';
  static const _privacy =
      'https://sites.google.com/view/movifyprivacypolicy/home';

  Future<void> _open(String url) async {
    if (!await launchUrl(Uri.parse(url))) {
      AppLogger.error('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(
      context,
    ).textTheme.labelSmall?.copyWith(color: context.colors.textContrast);
    final link = style?.copyWith(decoration: TextDecoration.underline);

    return Text.rich(
      TextSpan(
        style: style,
        children: [
          const TextSpan(text: 'By continuing, you agree to our '),
          WidgetSpan(
            child: GestureDetector(
              onTap: () => _open(_terms),
              child: Text('Terms', style: link),
            ),
          ),
          const TextSpan(text: ' and '),
          WidgetSpan(
            child: GestureDetector(
              onTap: () => _open(_privacy),
              child: Text('Privacy Policy', style: link),
            ),
          ),
        ],
      ),
      textAlign: TextAlign.center,
    );
  }
}
