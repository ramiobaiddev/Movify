import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/core/utils/app_logger.dart';
import 'package:movify/l10n/app_localizations.dart';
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
    final l10n = AppLocalizations.of(context)!;
    final style = Theme.of(
      context,
    ).textTheme.labelSmall?.copyWith(color: context.colors.textContrast);
    final link = style?.copyWith(decoration: TextDecoration.underline);

    return Text.rich(
      TextSpan(
        style: style,
        children: [
          TextSpan(text: l10n.byContinue),
          WidgetSpan(
            child: GestureDetector(
              onTap: () => _open(_terms),
              child: Text(l10n.terms, style: link),
            ),
          ),
          TextSpan(text: ' ${l10n.and.toLowerCase()} '),
          WidgetSpan(
            child: GestureDetector(
              onTap: () => _open(_privacy),
              child: Text(l10n.privacyPolicy, style: link),
            ),
          ),
        ],
      ),
      textAlign: TextAlign.center,
    );
  }
}
