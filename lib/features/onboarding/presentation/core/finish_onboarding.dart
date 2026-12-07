import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/core/analytics/firebase_analytics_service.dart';
import 'package:movify/core/di/service_locator.dart';
import 'package:movify/core/routing/route_name.dart';
import 'package:movify/core/whats_new/whats_new_gate.dart';
import 'package:movify/features/auth/presentation/cubits/session_cubit.dart';
import 'package:movify/features/settings/presentation/cubits/settings_cubit.dart';

/// Ends the first launch and opens Home: as a guest, or as the user who just
/// signed in with Google.
Future<void> finishOnboarding(
  BuildContext context, {
  required bool signedIn,
}) async {
  final session = context.read<SessionCubit>();
  final router = GoRouter.of(context);

  await getIt<SettingsCubit>().completeOnboarding();
  await WhatsNewGate.markSeen();
  if (signedIn) {
    await session.checkAuthStatus(isExplicitSignIn: true);
  } else {
    await session.enableGuestMode();
  }
  FirebaseAnalyticsService.instance.logOnboardingComplete(
    method: signedIn ? 'google' : 'guest',
  );
  router.goNamed(RouteName.home);
}
