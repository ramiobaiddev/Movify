import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movify/core/ads/cubits/interstitial_ad_cubit.dart';
import 'package:movify/core/di/service_locator.dart';
import 'package:movify/core/language/presentation/cubits/language_cubit.dart';
import 'package:movify/core/network/connectivity/connectivity_cubit.dart';
import 'package:movify/core/theme/cubit/theme_cubit.dart';
import 'package:movify/features/auth/presentation/cubits/session_cubit.dart';
import 'package:movify/features/details/presentation/cubits/trailer_player_cubit/trailer_player_cubit.dart';
import 'package:movify/features/details/presentation/widgets/common/trailer_back_handler.dart';
import 'package:movify/features/favorite/presentation/cubits/favorite_cubit.dart';
import 'package:movify/features/recently_viewed/presentation/cubit/viewing_history_cubit.dart';
import 'package:movify/features/reminders/presentation/cubit/announcements_cubit.dart';
import 'package:movify/features/reminders/presentation/cubit/notification_access_cubit.dart';
import 'package:movify/features/reminders/presentation/cubit/reminder_cubit.dart';
import 'package:movify/features/reminders/presentation/widgets/favorite_reminder_listener.dart';
import 'package:movify/features/settings/presentation/cubits/settings_cubit.dart';
import 'package:movify/main_widgets/custom_material_app.dart';

class MainMultiProviders extends StatelessWidget {
  const MainMultiProviders({super.key});

  @override
  Widget build(BuildContext context) => MultiBlocProvider(
    providers: [
      BlocProvider(create: (_) => getIt.get<ConnectivityCubit>()),
      BlocProvider.value(value: getIt.get<ThemeCubit>()),
      BlocProvider.value(value: getIt.get<SessionCubit>()..checkAuthStatus()),
      BlocProvider.value(value: getIt.get<SettingsCubit>()..checkSettings()),
      BlocProvider.value(value: getIt.get<LanguageCubit>()),
      BlocProvider(create: (_) => getIt.get<FavoriteCubit>(), lazy: false),
      BlocProvider(
        create: (_) => getIt.get<ViewingHistoryCubit>()..load(),
        lazy: false,
      ),
      BlocProvider(
        create: (_) => getIt.get<AnnouncementsCubit>()..load(),
        lazy: false,
      ),
      BlocProvider(
        create: (_) => getIt.get<NotificationAccessCubit>()..refresh(),
        lazy: false,
      ),
      BlocProvider(
        create: (_) => getIt.get<ReminderCubit>()..load(),
        lazy: false,
      ),
      BlocProvider(create: (_) => getIt.get<InterstitialAdCubit>()),
      BlocProvider(create: (_) => TrailerPlayerCubit()),
    ],
    child: const TrailerBackHandler(
      child: FavoriteReminderListener(child: CustomMaterialApp()),
    ),
  );
}
