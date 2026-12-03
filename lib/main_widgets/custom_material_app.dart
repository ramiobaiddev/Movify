import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:go_router/go_router.dart';
import 'package:movify/core/design_system/design_system.dart';
import 'package:movify/core/di/service_locator.dart';
import 'package:movify/core/language/presentation/cubits/language_cubit.dart';
import 'package:movify/core/network/connectivity/network_status_banner.dart';
import 'package:movify/core/theme/cubit/theme_cubit.dart';
import 'package:movify/l10n/app_localizations.dart';

class CustomMaterialApp extends StatelessWidget {
  const CustomMaterialApp({super.key});

  @override
  Widget build(BuildContext context) {
    final localeState = context.watch<LanguageCubit>().state;
    final themeState = context.watch<ThemeCubit>().state;
    final textScale = TextScale.of(context);
    return MaterialApp.router(
      routerConfig: getIt<GoRouter>(),
      debugShowCheckedModeBanner: false,

      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,

      builder: (context, child) {
        final previewed = DevicePreview.appBuilder(context, child);
        return Stack(
          children: [
            previewed,
            const RepaintBoundary(child: NetworkStatusBanner()),
          ],
        );
      },

      theme: MovifyTheme.light(textScale: textScale),
      darkTheme: MovifyTheme.dark(textScale: textScale),
      themeMode: themeState.mode,
      locale: localeState.locale,
      themeAnimationCurve: Curves.easeInOut,
      themeAnimationDuration: Motion.resolve(context, Motion.medium),
    );
  }
}
