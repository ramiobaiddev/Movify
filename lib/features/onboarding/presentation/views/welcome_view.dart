import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/features/auth/presentation/widgets/login_listener.dart';
import 'package:movify/features/onboarding/presentation/core/finish_onboarding.dart';
import 'package:movify/features/onboarding/presentation/widgets/welcome_background.dart';
import 'package:movify/features/onboarding/presentation/widgets/welcome_content.dart';

/// First screen of a fresh install: the poster waterfall, then Get started or
/// Sign in with Google. Needs a [LoginCubit] above it.
class WelcomeView extends StatelessWidget {
  const WelcomeView({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: context.colors.surfacePrimary,
    body: LoginListener(
      onSuccess: (context) => finishOnboarding(context, signedIn: true),
      child: Stack(
        fit: StackFit.expand,
        children: [
          const WelcomeBackground(),
          SafeArea(
            child: CustomScrollView(
              slivers: [
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: Align(
                    alignment: Alignment.bottomCenter,
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 480),
                      child: const WelcomeContent(),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}
