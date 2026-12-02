import 'package:flutter/material.dart';
import 'package:movify/constants/assets.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/features/auth/presentation/widgets/benefit_row.dart';
import 'package:movify/features/auth/presentation/widgets/google_sign_in_button.dart';
import 'package:movify/shared/presentation/widgets/terms_footer.dart';

/// Everything under the poster fan on Sign in (Figma "Sign in", variant A).
class SignInContent extends StatelessWidget {
  const SignInContent({super.key});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final colors = context.colors;

    return Padding(
      padding: const EdgeInsets.fromLTRB(Space.x2xl, 0, Space.x2xl, Space.x3xl),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: Space.lg,
        children: [
          Align(child: Image.asset(Assets.iconsAppIconForeground, height: 96)),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: Space.sm,
            children: [
              Text(
                'Keep your favorites safe',
                style: text.titleLarge?.copyWith(color: colors.textPrimary),
              ),
              Text(
                'Sign in to back up your movies and series and use them on all '
                'your devices.',
                style: text.bodyLarge?.copyWith(color: colors.textContrast),
              ),
            ],
          ),
          const Column(
            spacing: Space.md,
            children: [
              BenefitRow('Back up your favorites'),
              BenefitRow('Use them on every device'),
              BenefitRow('Your reminders stay on this phone'),
            ],
          ),
          const GoogleSignInButton(),
          const Center(child: TermsFooter()),
        ],
      ),
    );
  }
}
