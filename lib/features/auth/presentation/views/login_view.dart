import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/core/routing/route_name.dart';
import 'package:movify/features/auth/presentation/cubits/session_cubit.dart';
import 'package:movify/features/auth/presentation/widgets/login_listener.dart';
import 'package:movify/features/auth/presentation/widgets/sign_in_content.dart';
import 'package:movify/features/auth/presentation/widgets/sign_in_poster_fan.dart';
import 'package:movify/l10n/app_localizations.dart';
import 'package:movify/shared/presentation/widgets/headers/header_circle_action.dart';

/// Sign in (Figma "Sign in", variant A): a fan of posters, what an account
/// gives, and Google sign-in. Needs a [LoginCubit] above it.
class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.widthOf(context);
    final height = SignInPosterFan.heightForWidth(
      screenWidth,
    ).clamp(170.0, 500.0);

    return Scaffold(
      backgroundColor: context.colors.surfacePrimary,
      body: LoginListener(
        onSuccess: (context) async {
          final session = context.read<SessionCubit>();
          final router = GoRouter.of(context);
          await session.checkAuthStatus(isExplicitSignIn: true);
          router.goNamed(RouteName.home);
        },
        child: SafeArea(
          child: CustomScrollView(
            slivers: [
              SliverAppBar(
                automaticallyImplyLeading: false,
                flexibleSpace: const SignInPosterFan(),
                expandedHeight: height,
                leading: context.canPop()
                    ? Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: HeaderCircleAction(
                          icon: Icons.arrow_back_ios_new_outlined,
                          label: AppLocalizations.of(context)!.back,
                          onTap: () {
                            if (context.canPop()) {
                              context.pop();
                            }
                          },
                        ),
                      )
                    : null,
              ),
              SliverFillRemaining(
                hasScrollBody: false,
                // Sits at the bottom with a readable width, so a tablet
                // does not leave a blank strip under the form.
                child: Align(
                  alignment: Alignment.bottomCenter,
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 480),
                    child: const SignInContent(),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
