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

/// Sign in (Figma "Sign in", variant A): a fan of posters, what an account
/// gives, and Google sign-in. Needs a [LoginCubit] above it.
class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: context.colors.surfacePrimary,
    body: BlocListener<LoginCubit, LoginState>(
      listenWhen: (previous, current) =>
          previous.runtimeType != current.runtimeType,
      listener: (context, state) {
        if (state is LoginSuccess) {
          showSnackBar(context, color: context.colors.surfaceSuccess, text: 'Welcome !');
          context.read<SessionCubit>().checkAuthStatus(isExplicitSignIn: true);
          context.go(RoutePaths.home);
        }
        if (state is LoginFailure) {
          AppLogger.log(state.message);
          showSnackBar(context, color: context.colors.surfaceError, text: state.message);
        }
      },
      child: Column(
        children: [
          Expanded(
            child: Stack(
              alignment: Alignment.bottomCenter,
              children: [
                const SignInPosterFan(),
                if (context.canPop())
                  const Positioned(top: 0, left: 0, child: SafeArea(child: BackButton())),
              ],
            ),
          ),
          const SignInContent(),
        ],
      ),
    ),
  );
}
