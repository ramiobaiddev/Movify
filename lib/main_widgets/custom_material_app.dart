import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/core/di/service_locator.dart';
import 'package:movify/core/language/presentation/cubits/language_cubit.dart';
import 'package:movify/core/network/connectivity/network_status_banner.dart';
import 'package:movify/core/theme/cubit/theme_cubit.dart';
import 'package:movify/features/details/presentation/cubits/trailer_player_cubit/trailer_player_cubit.dart';
import 'package:movify/features/details/presentation/cubits/trailer_player_cubit/trailer_player_state.dart';
import 'package:movify/features/details/presentation/widgets/common/trailer_overlay.dart';
import 'package:movify/l10n/app_localizations.dart';

class CustomMaterialApp extends StatefulWidget {
  const CustomMaterialApp({super.key});

  @override
  State<CustomMaterialApp> createState() => _CustomMaterialAppState();
}

class _CustomMaterialAppState extends State<CustomMaterialApp> {
  late final GoRouter _router;
  late final OverlayEntry _trailerEntry;

  @override
  void initState() {
    super.initState();
    _router = getIt<GoRouter>();
    _trailerEntry = OverlayEntry(builder: (_) => const TrailerOverlay());
  }

  @override
  void dispose() {
    _trailerEntry.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final localeState = context.watch<LanguageCubit>().state;
    final themeState = context.watch<ThemeCubit>().state;
    final textScale = TextScale.of(context);
    return MaterialApp.router(
      routerConfig: _router,
      debugShowCheckedModeBanner: false,

      localizationsDelegates: const [
        AppLocalizations.delegate,
        ...GlobalMaterialLocalizations.delegates,
      ],
      supportedLocales: AppLocalizations.supportedLocales,

      builder: (context, child) => Stack(
        children: [
          if (child != null)
            BlocSelector<TrailerPlayerCubit, TrailerPlayerState, bool>(
              selector: (state) => state.isFullscreen,
              builder: (context, isFullscreen) =>
                  Offstage(offstage: isFullscreen, child: child),
            ),
          RepaintBoundary(child: Overlay(initialEntries: [_trailerEntry])),
          const RepaintBoundary(child: NetworkStatusBanner()),
        ],
      ),

      theme: MovifyTheme.light(textScale: textScale),
      darkTheme: MovifyTheme.dark(textScale: textScale),
      themeMode: themeState.mode,
      locale: localeState.locale,
      themeAnimationCurve: Curves.easeInOut,
      themeAnimationDuration: Motion.resolve(context, Motion.medium),
    );
  }
}
