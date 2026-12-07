import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/components/app_icon.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/features/auth/presentation/widgets/benefit_row.dart';
import 'package:movify/features/auth/presentation/widgets/google_sign_in_button.dart';
import 'package:movify/l10n/app_localizations.dart';
import 'package:movify/shared/presentation/widgets/terms_footer.dart';

/// Everything under the poster fan on Sign in (Figma "Sign in", variant A).
class SignInContent extends StatelessWidget {
  const SignInContent({super.key});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final colors = context.colors;
    final l10n = AppLocalizations.of(context)!;

    return Padding(
      padding: const EdgeInsets.fromLTRB(Space.x2xl, 0, Space.x2xl, Space.x3xl),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: Space.lg,
        children: [
          const Align(child: AppIcon(size: 96)),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: Space.sm,
            children: [
              Text(
                l10n.signInBenefitTitle,
                style: text.titleLarge?.copyWith(color: colors.textPrimary),
              ),
              Text(
                l10n.signInBenefitDescription,
                style: text.bodyLarge?.copyWith(color: colors.textContrast),
              ),
            ],
          ),
          Column(
            spacing: Space.md,
            children: [
              BenefitRow(l10n.signInBenefitBackup),
              BenefitRow(l10n.signInBenefitDevices),
              BenefitRow(l10n.signInBenefitReminders),
            ],
          ),
          const GoogleSignInButton(),
          const Center(child: TermsFooter()),
        ],
      ),
    );
  }
}
