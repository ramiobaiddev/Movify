import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/core/routing/route_paths.dart';
import 'package:movify/core/utils/app_logger.dart';
import 'package:movify/features/auth/presentation/cubits/login_cubit.dart';
import 'package:movify/features/auth/presentation/cubits/login_state.dart';
import 'package:movify/features/auth/presentation/cubits/session_cubit.dart';
import 'package:movify/features/auth/presentation/widgets/sign_in_content.dart';
import 'package:movify/features/auth/presentation/widgets/sign_in_poster_fan.dart';
import 'package:movify/shared/presentation/utils/show_snack_bar.dart';
import 'package:movify/shared/presentation/widgets/headers/header_circle_action.dart';

/// Sign in (Figma "Sign in", variant A): a fan of posters, what an account
/// gives, and Google sign-in. Needs a [LoginCubit] above it.
class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.widthOf(context);
    final height = (screenWidth * 8.5 / 16).clamp(170.0, 500.0);

    return Scaffold(
      backgroundColor: context.colors.surfacePrimary,
      body: BlocListener<LoginCubit, LoginState>(
        listenWhen: (previous, current) =>
            previous.runtimeType != current.runtimeType,
        listener: (context, state) {
          if (state is LoginSuccess) {
            showSnackBar(
              context,
              color: context.colors.surfaceSuccess,
              text: 'Welcome !',
            );
            context.read<SessionCubit>().checkAuthStatus(
              isExplicitSignIn: true,
            );
            context.go(RoutePaths.home);
          }
          if (state is LoginFailure) {
            AppLogger.log(state.message);
            showSnackBar(
              context,
              color: context.colors.surfaceError,
              text: state.message,
            );
          }
        },
        child: SafeArea(
          child: CustomScrollView(
            slivers: [
              SliverAppBar(
                automaticallyImplyLeading: false,

                flexibleSpace: const SignInPosterFan(),
                expandedHeight: height,
                title: HeaderCircleAction(
                  icon: Icons.arrow_back_ios_new_outlined,
                  label: 'Back',
                  onTap: context.pop,
                ),
              ),
              const SliverFillRemaining(
                hasScrollBody: false,
                // Sits at the bottom with a readable width, so a tablet
                // does not leave a blank strip under the form.
                child: Align(
                  alignment: Alignment.bottomCenter,
                  child: ConstrainedBox(
                    constraints: BoxConstraints(maxWidth: 480),
                    child: SignInContent(),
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
