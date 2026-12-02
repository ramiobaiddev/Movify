// lib/core/di/get_it.dart

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:movify/config/env/app_config.dart';
import 'package:movify/core/ads/cubits/interstitial_ad_cubit.dart';
import 'package:movify/core/ads/cubits/privacy_options_cubit.dart';
import 'package:movify/core/language/presentation/cubits/language_cubit.dart';
import 'package:movify/core/network/api/services/api_service.dart';
import 'package:movify/core/network/client/dio_client.dart';
import 'package:movify/core/network/client/dio_factory.dart';
import 'package:movify/core/network/connectivity/connectivity_cubit.dart';
import 'package:movify/core/notification/notification_service.dart';
import 'package:movify/core/notification/settings/data/repos/notification_settings_repo_impl.dart';
import 'package:movify/core/notification/settings/domain/repos/notification_settings_repo.dart';
import 'package:movify/core/notification/settings/domain/usecases/check_notification_permanently_denied_usecase.dart';
import 'package:movify/core/notification/settings/domain/usecases/get_notification_status_usecase.dart';
import 'package:movify/core/notification/settings/domain/usecases/open_notification_settings_usecase.dart';
import 'package:movify/core/notification/settings/domain/usecases/request_notification_permission_usecase.dart';
import 'package:movify/core/notification/settings/presentation/notification_settings/notification_settings_cubit.dart';
import 'package:movify/core/routing/app_router.dart';
import 'package:movify/core/services/app_review_service.dart';
import 'package:movify/core/services/app_update_service.dart';
import 'package:movify/core/theme/cubit/theme_cubit.dart';
import 'package:movify/features/auth/data/data_sources/local/auth_local_data_source.dart';
import 'package:movify/features/auth/data/data_sources/local/auth_local_data_source_impl.dart';
import 'package:movify/features/auth/data/data_sources/remote/auth_remote_data_source.dart';
import 'package:movify/features/auth/data/data_sources/remote/auth_remote_data_source_impl.dart';
import 'package:movify/features/auth/data/repos/auth_repo_impl.dart';
import 'package:movify/features/auth/domain/repos/auth_repo.dart';
import 'package:movify/features/auth/domain/use_cases/delete_user_account_use_case.dart';
import 'package:movify/features/auth/domain/use_cases/disable_guest_mode_use_case.dart';
import 'package:movify/features/auth/domain/use_cases/enable_guest_mode_use_case.dart';
import 'package:movify/features/auth/domain/use_cases/get_current_user_use_case.dart';
import 'package:movify/features/auth/domain/use_cases/sign_in_with_google_use_case.dart';
import 'package:movify/features/auth/domain/use_cases/sign_out_use_case.dart';
import 'package:movify/features/auth/presentation/cubits/login_cubit.dart';
import 'package:movify/features/auth/presentation/cubits/session_cubit.dart';
import 'package:movify/features/details/data/data_sources/remote/movies/remote_movie_details_data_source.dart';
import 'package:movify/features/details/data/data_sources/remote/movies/remote_movie_details_data_source_impl.dart';
import 'package:movify/features/details/data/data_sources/remote/series/remote_series_details_data_source.dart';
import 'package:movify/features/details/data/data_sources/remote/series/remote_series_details_data_source_impl.dart';
import 'package:movify/features/details/data/repos/movie_details_repo_impl.dart';
import 'package:movify/features/details/data/repos/series_details_repo_impl.dart';
import 'package:movify/features/details/domain/repo/movie_details_repo.dart';
import 'package:movify/features/details/domain/repo/series_details_repo.dart';
import 'package:movify/features/details/domain/use_cases/movies/fetch_collections_use_case.dart';
import 'package:movify/features/details/domain/use_cases/movies/fetch_movie_details_use_case.dart';
import 'package:movify/features/details/domain/use_cases/movies/fetch_movies_recommendations_use_case.dart';
import 'package:movify/features/details/domain/use_cases/movies/fetch_similar_movies_use_case.dart';
import 'package:movify/features/details/domain/use_cases/tv/fetch_series_recommendations_use_case.dart';
import 'package:movify/features/details/domain/use_cases/tv/fetch_series_season_details.dart';
import 'package:movify/features/details/domain/use_cases/tv/fetch_similar_series_use_case.dart';
import 'package:movify/features/details/domain/use_cases/tv/fetch_tv_show_details_use_case.dart';
import 'package:movify/features/details/presentation/cubits/details_cubit/details_cubit.dart';
import 'package:movify/features/details/presentation/cubits/fetch_collection_cubit/fetch_collection_cubit.dart';
import 'package:movify/features/details/presentation/cubits/fetch_details_cubit/fetch_details_cubit.dart';
import 'package:movify/features/details/presentation/cubits/fetch_series_season_details_cubit/fetch_series_season_details_cubit.dart';
import 'package:movify/features/details/presentation/cubits/season_cubit/season_cubit.dart';
import 'package:movify/features/details/presentation/feeds/related_fetchers.dart';
import 'package:movify/features/discover/data/data_sources/remote_discover_data_source.dart';
import 'package:movify/features/discover/data/data_sources/remote_discover_data_source_impl.dart';
import 'package:movify/features/discover/data/repos/discover_repo_impl.dart';
import 'package:movify/features/discover/domain/repos/discover_repo.dart';
import 'package:movify/features/discover/domain/use_cases/fetch_movie_by_genre_use_case.dart';
import 'package:movify/features/discover/domain/use_cases/fetch_movie_by_keywords_use_case.dart';
import 'package:movify/features/discover/domain/use_cases/fetch_series_by_genre_use_case.dart';
import 'package:movify/features/discover/domain/use_cases/fetch_series_by_keywords_use_case.dart';
import 'package:movify/features/discover/presentation/cubits/fetch_items_by_keywords_cubit.dart';
import 'package:movify/features/favorite/data/data_sources/local/local_favorite_data_source.dart';
import 'package:movify/features/favorite/data/data_sources/local/local_favorite_data_source_impl.dart';
import 'package:movify/features/favorite/data/data_sources/remote/remote_favorite_data_source.dart';
import 'package:movify/features/favorite/data/data_sources/remote/remote_favorite_data_source_impl.dart';
import 'package:movify/features/favorite/data/repos/favorite_repo_impl.dart';
import 'package:movify/features/favorite/domain/repos/favorite_repo.dart';
import 'package:movify/features/favorite/domain/use_cases/add_favorite_use_case.dart';
import 'package:movify/features/favorite/domain/use_cases/get_favorite_use_case.dart';
import 'package:movify/features/favorite/domain/use_cases/merge_guest_favorites_use_case.dart';
import 'package:movify/features/favorite/domain/use_cases/pull_cloud_favorites_use_case.dart';
import 'package:movify/features/favorite/domain/use_cases/remove_favorite_use_case.dart';
import 'package:movify/features/favorite/presentation/cubits/favorite_cubit.dart';
import 'package:movify/features/home/data/data_sources/remote/remote_home_data_source.dart';
import 'package:movify/features/home/data/data_sources/remote/remote_home_data_source_impl.dart';
import 'package:movify/features/home/data/repos/home_repo_impl.dart';
import 'package:movify/features/home/domian/repos/home_repo.dart';
import 'package:movify/features/home/domian/use_cases/get_movies_use_case.dart';
import 'package:movify/features/home/domian/use_cases/get_series_use_case.dart';
import 'package:movify/features/home/presentation/blocs/movie_bloc.dart';
import 'package:movify/features/home/presentation/blocs/series_bloc.dart';
import 'package:movify/features/home/presentation/feeds/feed_fetchers.dart';
import 'package:movify/features/people/data/data_sources/remote_people_data_source.dart';
import 'package:movify/features/people/data/data_sources/remote_people_data_source_impl.dart';
import 'package:movify/features/people/data/repos/people_repo_impl.dart';
import 'package:movify/features/people/domain/repo/people_repo.dart';
import 'package:movify/features/people/domain/use_cases/get_person_details_use_case.dart';
import 'package:movify/features/people/domain/use_cases/get_popular_people_use_case.dart';
import 'package:movify/features/people/presentation/cubits/person_details_cubit.dart';
import 'package:movify/features/recently_viewed/data/viewing_history_repo_impl.dart';
import 'package:movify/features/recently_viewed/domain/repo/viewing_history_repo.dart';
import 'package:movify/features/recently_viewed/presentation/cubit/viewing_history_cubit.dart';
import 'package:movify/features/reminders/data/announcement_repo_impl.dart';
import 'package:movify/features/reminders/data/fcm_announcement_topic.dart';
import 'package:movify/features/reminders/data/local_reminder_notifier.dart';
import 'package:movify/features/reminders/data/notification_prompt_store.dart';
import 'package:movify/features/reminders/data/reminder_repo_impl.dart';
import 'package:movify/features/reminders/data/tmdb_upcoming_episode_source.dart';
import 'package:movify/features/reminders/domain/announcement_topic.dart';
import 'package:movify/features/reminders/domain/favorite_reminder_sync.dart';
import 'package:movify/features/reminders/domain/reminder_notifier.dart';
import 'package:movify/features/reminders/domain/repo/announcement_repo.dart';
import 'package:movify/features/reminders/domain/repo/reminder_repo.dart';
import 'package:movify/features/reminders/domain/upcoming_episode_source.dart';
import 'package:movify/features/reminders/presentation/cubit/announcements_cubit.dart';
import 'package:movify/features/reminders/presentation/cubit/notification_access_cubit.dart';
import 'package:movify/features/reminders/presentation/cubit/reminder_cubit.dart';
import 'package:movify/features/search/data/data_sources/local/local_search_history_data_source.dart';
import 'package:movify/features/search/data/data_sources/local/local_search_history_data_source_impl.dart';
import 'package:movify/features/search/data/data_sources/remote/remote_search_data_source.dart';
import 'package:movify/features/search/data/data_sources/remote/remote_search_data_source_impl.dart';
import 'package:movify/features/search/data/repos/search_history_repo_impl.dart';
import 'package:movify/features/search/data/repos/search_repo_impl.dart';
import 'package:movify/features/search/domain/repo/search_history.dart';
import 'package:movify/features/search/domain/repo/search_repo.dart';
import 'package:movify/features/search/domain/use_cases/add_to_history_use_case.dart';
import 'package:movify/features/search/domain/use_cases/clear_search_history_use_case.dart';
import 'package:movify/features/search/domain/use_cases/delete_from_search_history_use_case.dart';
import 'package:movify/features/search/domain/use_cases/get_search_history_use_case.dart';
import 'package:movify/features/search/presentation/cubits/search_cubit/search_cubit.dart';
import 'package:movify/features/search/presentation/cubits/search_history_cubit.dart';
import 'package:movify/features/settings/data/data_sources/local/settings_local_data_source.dart';
import 'package:movify/features/settings/data/data_sources/local/settings_local_data_source_impl.dart';
import 'package:movify/features/settings/data/repos/settings_repo_impl.dart';
import 'package:movify/features/settings/domain/repos/settings_repo.dart';
import 'package:movify/features/settings/domain/use_cases/get_is_first_time_use_case.dart';
import 'package:movify/features/settings/domain/use_cases/set_is_first_time_use_case.dart';
import 'package:movify/features/settings/presentation/cubits/settings_cubit.dart';
import 'package:movify/shared/data/data_sources/remote_media_data_source.dart';
import 'package:movify/shared/data/data_sources/remote_media_data_source_impl.dart';
import 'package:movify/shared/data/repos/media_repo_impl.dart';
import 'package:movify/shared/domain/repos/media_repo.dart';
import 'package:movify/shared/domain/use_cases/discover_media_use_case.dart';
import 'package:movify/shared/domain/use_cases/get_movie_feed_use_case.dart';
import 'package:movify/shared/domain/use_cases/get_series_feed_use_case.dart';
import 'package:movify/shared/domain/use_cases/get_trending_use_case.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

final GetIt getIt = GetIt.instance;

Future<void> setupDependencies() async {
  // Order is critical — each step depends on the previous one.
  await _registerCoreSync(); // 1. infrastructure (Dio, Prefs, Firebase)
  _registerExternalDependencies(); // 2. third-party singletons
  _registerDataSources(); // 4. data sources (need AuthEventSink ready)
  _registerRepositories(); // 5. repos (need data sources + AuthEventSink)
  _registerUseCases(); // 6. use cases (need repos)
  _registerCubits(); // 7. feature cubits (need use cases)
  _registerAuthCubits(); // 8. session + login (need ListenToAuthEventsUseCase)
  _registerSettings(); // 9. settings
  _registerNotificationSettings(); // 9.5 notification settings
  _registerRouter(); // 10. router (needs SessionCubit + SettingsCubit)
}

// ── 1. Core sync ──────────────────────────────────────────────────────────

Future<void> _registerCoreSync() async {
  final sharedPrefs = await SharedPreferences.getInstance();
  if (!getIt.isRegistered<SharedPreferences>()) {
    getIt.registerSingleton<SharedPreferences>(sharedPrefs);
  }
  final packageInfo = await PackageInfo.fromPlatform();
  if (!getIt.isRegistered<PackageInfo>()) {
    getIt.registerSingleton<PackageInfo>(packageInfo);
  }
  if (!getIt.isRegistered<ConnectivityCubit>()) {
    getIt.registerLazySingleton<ConnectivityCubit>(() => ConnectivityCubit());
  }
  if (!getIt.isRegistered<LanguageCubit>()) {
    getIt.registerLazySingleton<LanguageCubit>(() => LanguageCubit());
  }

  // Build DioClient with all interceptors and cache initialized.
  // Awaited — no race condition.
  if (!getIt.isRegistered<DioClient>()) {
    final dioClient = await DioFactory.create(
      tmdbApiKey: getIt<AppConfig>().tmdbApiKey,
      networkInfo: getIt<ConnectivityCubit>(),
      firebaseAuth: FirebaseAuth.instance,
    );
    getIt.registerSingleton<DioClient>(dioClient);
  }

  if (!getIt.isRegistered<ApiService>()) {
    getIt.registerLazySingleton<ApiService>(
      () => ApiService(
        dioClient: getIt<DioClient>(),
        language: getIt<LanguageCubit>().state.locale.languageCode,
      ),
    );
  }
  if (!getIt.isRegistered<FirebaseFirestore>()) {
    getIt.registerLazySingleton<FirebaseFirestore>(
      () => FirebaseFirestore.instance,
    );
  }
}

// ── 2. External ───────────────────────────────────────────────────────────

void _registerExternalDependencies() {
  if (!getIt.isRegistered<FirebaseAuth>()) {
    getIt.registerLazySingleton<FirebaseAuth>(() => FirebaseAuth.instance);
  }
  if (!getIt.isRegistered<GoogleSignIn>()) {
    getIt.registerLazySingleton<GoogleSignIn>(
      () => GoogleSignIn(scopes: ['email', 'profile']),
    );
  }
  if (!getIt.isRegistered<AppReviewService>()) {
    getIt.registerLazySingleton<AppReviewService>(() => AppReviewServiceImpl());
  }
  if (!getIt.isRegistered<AppUpdateService>()) {
    getIt.registerLazySingleton<AppUpdateService>(
      () => const AppUpdateServiceImpl(),
    );
  }
}

// ── 4. Data sources ───────────────────────────────────────────────────────

void _registerDataSources() {
  getIt.registerLazySingleton<RemoteMediaDataSource>(
    () => RemoteMediaDataSourceImpl(apiService: getIt<ApiService>()),
  );
  getIt.registerLazySingleton<RemoteHomeDataSource>(
    () => RemoteHomeDataSourceImpl(apiService: getIt<ApiService>()),
  );
  getIt.registerLazySingleton<RemoteSearchDataSource>(
    () => RemoteSearchDataSourceImpl(apiService: getIt<ApiService>()),
  );
  getIt.registerLazySingleton<RemotePeopleDataSource>(
    () => RemotePeopleDataSourceImpl(apiService: getIt<ApiService>()),
  );
  getIt.registerLazySingleton<RemoteMovieDetailsDataSource>(
    () => RemoteMovieDetailsDataSourceImpl(apiService: getIt<ApiService>()),
  );
  getIt.registerLazySingleton<RemoteSeriesDetailsDataSource>(
    () => RemoteSeriesDetailsDataSourceImpl(apiService: getIt<ApiService>()),
  );
  getIt.registerLazySingleton<DiscoverRemoteDataSource>(
    () => DiscoverRemoteDataSourceImpl(apiService: getIt<ApiService>()),
  );
  getIt.registerLazySingleton<LocalSearchHistoryDataSource>(
    () => LocalSearchDataSourceImpl(),
  );
  getIt.registerLazySingleton<AuthLocalDataSource>(
    () =>
        AuthLocalDataSourceImpl(sharedPreferences: getIt<SharedPreferences>()),
  );
  getIt.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(
      firebaseAuth: getIt<FirebaseAuth>(),
      googleSignIn: getIt<GoogleSignIn>(),
      firestore: getIt<FirebaseFirestore>(),
    ),
  );
  getIt.registerLazySingleton<LocalFavoriteDataSource>(
    () => LocalFavoriteDataSourceImpl(),
  );
  getIt.registerLazySingleton<RemoteFavoriteDataSource>(
    () => RemoteFavoriteDataSourceImpl(firestore: getIt<FirebaseFirestore>()),
  );
  getIt.registerLazySingleton<SettingsLocalDataSource>(
    () => SettingsLocalDataSourceImpl(
      sharedPreferences: getIt<SharedPreferences>(),
    ),
  );
}

// ── 5. Repositories ───────────────────────────────────────────────────────

void _registerRepositories() {
  getIt.registerLazySingleton<MediaRepo>(
    () => MediaRepoImpl(remote: getIt<RemoteMediaDataSource>()),
  );
  getIt.registerLazySingleton<HomeRepo>(
    () => HomeRepoImpl(remoteHomeDataSource: getIt<RemoteHomeDataSource>()),
  );
  getIt.registerLazySingleton<SearchRepo>(
    () => SearchRepoImpl(remoteDataSource: getIt<RemoteSearchDataSource>()),
  );
  getIt.registerLazySingleton<PeopleRepo>(
    () => PeopleRepoImpl(remoteDataSource: getIt<RemotePeopleDataSource>()),
  );
  getIt.registerLazySingleton<GetPopularPeopleUseCase>(
    () => GetPopularPeopleUseCase(getIt<PeopleRepo>()),
  );
  getIt.registerLazySingleton<GetPersonDetailsUseCase>(
    () => GetPersonDetailsUseCase(getIt<PeopleRepo>()),
  );
  getIt.registerLazySingleton<SearchHistoryRepo>(
    () => SearchHistoryRepoImpl(
      localSearchDataSource: getIt<LocalSearchHistoryDataSource>(),
    ),
  );
  getIt.registerLazySingleton<DiscoverRepo>(
    () => DiscoverRepoImpl(remoteDataSource: getIt<DiscoverRemoteDataSource>()),
  );
  final authRepoImpl = AuthRepoImpl(
    localDataSource: getIt<AuthLocalDataSource>(),
    remoteDataSource: getIt<AuthRemoteDataSource>(),
  );
  // AuthRepoImpl now receives AuthEventSink — it pushes events to the vendor.
  getIt.registerLazySingleton<AuthRepo>(() => authRepoImpl);

  getIt.registerLazySingleton<FavoriteRepo>(
    () => FavoritesRepositoryImpl(
      remoteDataSource: getIt<RemoteFavoriteDataSource>(),
      localDataSource: getIt<LocalFavoriteDataSource>(),
    ),
  );
  getIt.registerLazySingleton<MovieDetailsRepo>(
    () => MovieDetailsRepoImpl(
      remoteDataSource: getIt<RemoteMovieDetailsDataSource>(),
    ),
  );
  getIt.registerLazySingleton<SeriesDetailsRepo>(
    () => SeriesDetailsRepoImpl(
      remoteSeriesDetailsDataSource: getIt<RemoteSeriesDetailsDataSource>(),
    ),
  );
  getIt.registerLazySingleton<ViewingHistoryRepo>(ViewingHistoryRepoImpl.new);
  getIt.registerLazySingleton<ReminderRepo>(ReminderRepoImpl.new);
  getIt.registerLazySingleton<AnnouncementRepo>(
    () => AnnouncementRepoImpl(getIt<FirebaseFirestore>()),
  );
  getIt.registerLazySingleton<ReminderNotifier>(
    () => LocalReminderNotifier(NotificationService.instance.local),
  );
  getIt.registerLazySingleton<SettingsRepo>(
    () => SettingsRepoImpl(localDataSource: getIt<SettingsLocalDataSource>()),
  );
}

// ── 6. Use cases ──────────────────────────────────────────────────────────

void _registerUseCases() {
  _registerAuthUseCases();
  _registerHomeUseCases();
  _registerDetailsUseCases();
  _registerSearchHistoryUseCases();
  _registerDiscoverUseCases();
  _registerFavoriteUseCases();
}

void _registerAuthUseCases() {
  // Note: ListenToAuthEventsUseCase is registered in _registerShared()
  // because repos need it before use cases are registered.
  getIt.registerLazySingleton<SignInWithGoogleUseCase>(
    () => SignInWithGoogleUseCase(getIt<AuthRepo>()),
  );
  getIt.registerLazySingleton<SignOutUseCase>(
    () => SignOutUseCase(getIt<AuthRepo>()),
  );
  getIt.registerLazySingleton<DeleteUserAccountUseCase>(
    () => DeleteUserAccountUseCase(getIt<AuthRepo>()),
  );
  getIt.registerLazySingleton<GetCurrentUserUseCase>(
    () => GetCurrentUserUseCase(getIt<AuthRepo>()),
  );
  getIt.registerLazySingleton<EnableGuestModeUseCase>(
    () => EnableGuestModeUseCase(getIt<AuthRepo>()),
  );
  getIt.registerLazySingleton<DisableGuestModeUseCase>(
    () => DisableGuestModeUseCase(getIt<AuthRepo>()),
  );
}

void _registerHomeUseCases() {
  getIt.registerLazySingleton<DiscoverMediaUseCase>(
    () => DiscoverMediaUseCase(getIt<MediaRepo>()),
  );
  getIt.registerLazySingleton<GetTrendingUseCase>(
    () => GetTrendingUseCase(getIt<MediaRepo>()),
  );
  getIt.registerLazySingleton<GetMovieFeedUseCase>(
    () => GetMovieFeedUseCase(getIt<MediaRepo>()),
  );
  getIt.registerLazySingleton<GetSeriesFeedUseCase>(
    () => GetSeriesFeedUseCase(getIt<MediaRepo>()),
  );
  getIt.registerLazySingleton<FeedFetchers>(
    () => FeedFetchers(
      getMovies: getIt<GetMovieFeedUseCase>(),
      getSeries: getIt<GetSeriesFeedUseCase>(),
      getTrending: getIt<GetTrendingUseCase>(),
      discoverMedia: getIt<DiscoverMediaUseCase>(),
    ),
  );
  getIt.registerLazySingleton<GetMoviesUseCase>(
    () => GetMoviesUseCase(homeRepo: getIt<HomeRepo>()),
  );
  getIt.registerLazySingleton<GetSeriesUseCase>(
    () => GetSeriesUseCase(homeRepo: getIt<HomeRepo>()),
  );
}

void _registerDetailsUseCases() {
  getIt.registerLazySingleton<FetchMovieDetailsUseCase>(
    () => FetchMovieDetailsUseCase(movieDetailsRepo: getIt<MovieDetailsRepo>()),
  );
  getIt.registerLazySingleton<FetchTvShowDetailsUseCase>(
    () => FetchTvShowDetailsUseCase(
      seriesDetailsRepo: getIt<SeriesDetailsRepo>(),
    ),
  );
  getIt.registerLazySingleton<FetchMoviesRecommendationsUseCase>(
    () => FetchMoviesRecommendationsUseCase(
      movieDetailsRepo: getIt<MovieDetailsRepo>(),
    ),
  );
  getIt.registerLazySingleton<FetchSeriesRecommendationsUseCase>(
    () => FetchSeriesRecommendationsUseCase(
      seriesDetailsRepo: getIt<SeriesDetailsRepo>(),
    ),
  );
  getIt.registerLazySingleton<FetchSimilarMoviesUseCase>(
    () =>
        FetchSimilarMoviesUseCase(movieDetailsRepo: getIt<MovieDetailsRepo>()),
  );
  getIt.registerLazySingleton<RelatedFetchers>(
    () => RelatedFetchers(
      movieRecommendations: getIt<FetchMoviesRecommendationsUseCase>(),
      movieSimilar: getIt<FetchSimilarMoviesUseCase>(),
      seriesRecommendations: getIt<FetchSeriesRecommendationsUseCase>(),
      seriesSimilar: getIt<FetchSimilarSeriesUseCase>(),
    ),
  );
  getIt.registerLazySingleton<FetchSimilarSeriesUseCase>(
    () => FetchSimilarSeriesUseCase(
      seriesDetailsRepo: getIt<SeriesDetailsRepo>(),
    ),
  );
  getIt.registerLazySingleton<FetchSeriesSeasonDetailsUseCase>(
    () => FetchSeriesSeasonDetailsUseCase(
      seriesDetailsRepo: getIt<SeriesDetailsRepo>(),
    ),
  );
  getIt.registerLazySingleton<FetchCollectionsUseCase>(
    () => FetchCollectionsUseCase(movieDetailsRepo: getIt<MovieDetailsRepo>()),
  );
}

void _registerSearchHistoryUseCases() {
  getIt.registerLazySingleton<GetSearchHistoryUseCase>(
    () =>
        GetSearchHistoryUseCase(searchHistoryRepo: getIt<SearchHistoryRepo>()),
  );
  getIt.registerLazySingleton<AddSearchHistoryUseCase>(
    () =>
        AddSearchHistoryUseCase(searchHistoryRepo: getIt<SearchHistoryRepo>()),
  );
  getIt.registerLazySingleton<DeleteSearchHistoryUseCase>(
    () => DeleteSearchHistoryUseCase(
      searchHistoryRepo: getIt<SearchHistoryRepo>(),
    ),
  );
  getIt.registerLazySingleton<ClearSearchHistoryUseCase>(
    () => ClearSearchHistoryUseCase(
      searchHistoryRepo: getIt<SearchHistoryRepo>(),
    ),
  );
}

void _registerDiscoverUseCases() {
  getIt.registerLazySingleton<FetchMoviesByGenreUseCase>(
    () => FetchMoviesByGenreUseCase(getIt<DiscoverRepo>()),
  );
  getIt.registerLazySingleton<FetchSeriesByGenreUseCase>(
    () => FetchSeriesByGenreUseCase(getIt<DiscoverRepo>()),
  );
  getIt.registerLazySingleton<FetchMoviesByKeywordsUseCase>(
    () => FetchMoviesByKeywordsUseCase(repo: getIt<DiscoverRepo>()),
  );
  getIt.registerLazySingleton<FetchSeriesByKeywordsUseCase>(
    () => FetchSeriesByKeywordsUseCase(repo: getIt<DiscoverRepo>()),
  );
}

void _registerFavoriteUseCases() {
  getIt.registerLazySingleton(() => GetFavoritesUseCase(getIt<FavoriteRepo>()));
  getIt.registerLazySingleton(() => AddFavoriteUseCase(getIt<FavoriteRepo>()));
  getIt.registerLazySingleton(
    () => RemoveFavoriteUseCase(getIt<FavoriteRepo>()),
  );
  getIt.registerLazySingleton(
    () => MergeGuestFavoritesUseCase(getIt<FavoriteRepo>()),
  );
  getIt.registerLazySingleton(
    () => PullCloudFavoritesUseCase(getIt<FavoriteRepo>()),
  );
}

// ── 7. Feature cubits ─────────────────────────────────────────────────────

void _registerCubits() {
  getIt.registerFactory<PrivacyOptionsCubit>(() => PrivacyOptionsCubit());
  getIt.registerLazySingleton<ThemeCubit>(() => ThemeCubit());

  getIt.registerLazySingleton<MovieBloc>(
    () => MovieBloc(getMoviesUseCase: getIt<GetMoviesUseCase>()),
  );
  getIt.registerLazySingleton<SeriesBloc>(
    () => SeriesBloc(getSeriesUseCase: getIt<GetSeriesUseCase>()),
  );

  // FavoriteCubit now subscribes to auth stream autonomously.
  // No more UI coordination needed.
  getIt.registerFactory<FavoriteCubit>(
    () => FavoriteCubit(
      mergeGuestFavoritesUseCase: getIt<MergeGuestFavoritesUseCase>(),
      pullCloudFavoritesUseCase: getIt<PullCloudFavoritesUseCase>(),
      getFavoritesUseCase: getIt<GetFavoritesUseCase>(),
      addFavoriteUseCase: getIt<AddFavoriteUseCase>(),
      removeFavoriteUseCase: getIt<RemoveFavoriteUseCase>(),
      sessionStream: getIt<SessionCubit>().stream,
      initialSessionState: getIt<SessionCubit>().state,
      appReviewService: getIt<AppReviewService>(),
    ),
  );

  getIt.registerFactory<FetchDetailsCubit>(
    () => FetchDetailsCubit(
      fetchMovieDetailsUseCase: getIt<FetchMovieDetailsUseCase>(),
      fetchTvShowDetailsUseCase: getIt<FetchTvShowDetailsUseCase>(),
    ),
  );
  getIt.registerFactory<DetailsCubit>(
    () => DetailsCubit(
      fetchMovie: getIt<FetchMovieDetailsUseCase>(),
      fetchSeries: getIt<FetchTvShowDetailsUseCase>(),
    ),
  );
  getIt.registerFactory<SeasonCubit>(
    () => SeasonCubit(getIt<FetchSeriesSeasonDetailsUseCase>()),
  );
  getIt.registerFactory<PersonDetailsCubit>(
    () => PersonDetailsCubit(getIt<GetPersonDetailsUseCase>()),
  );
  getIt.registerFactory<SearchCubit>(
    () => SearchCubit(
      searchRepo: getIt<SearchRepo>(),
      historyRepo: getIt<SearchHistoryRepo>(),
    ),
  );
  getIt.registerFactory<FetchSeriesSeasonDetailsCubit>(
    () =>
        FetchSeriesSeasonDetailsCubit(getIt<FetchSeriesSeasonDetailsUseCase>()),
  );
  getIt.registerFactory<FetchCollectionCubit>(
    () => FetchCollectionCubit(
      fetchCollectionsUseCase: getIt<FetchCollectionsUseCase>(),
    ),
  );
  getIt.registerFactory<FetchItemsByKeywordsCubit>(
    () => FetchItemsByKeywordsCubit(
      fetchMoviesByKeywordsUseCase: getIt<FetchMoviesByKeywordsUseCase>(),
      fetchSeriesByKeywordsUseCase: getIt<FetchSeriesByKeywordsUseCase>(),
    ),
  );
  getIt.registerFactory<SearchHistoryCubit>(
    () => SearchHistoryCubit(
      getIt<GetSearchHistoryUseCase>(),
      getIt<AddSearchHistoryUseCase>(),
      getIt<DeleteSearchHistoryUseCase>(),
      getIt<ClearSearchHistoryUseCase>(),
    ),
  );
  getIt.registerLazySingleton<UpcomingEpisodeSource>(
    () => TmdbUpcomingEpisodeSource(
      getIt<FetchTvShowDetailsUseCase>(),
      getIt<FetchSeriesSeasonDetailsUseCase>(),
    ),
  );
  getIt.registerLazySingleton<FavoriteReminderSync>(
    () => FavoriteReminderSync(
      getIt<ReminderRepo>(),
      getIt<UpcomingEpisodeSource>(),
    ),
  );
  getIt.registerLazySingleton<AnnouncementTopic>(
    () => FcmAnnouncementTopic(FirebaseMessaging.instance),
  );
  getIt.registerFactory<AnnouncementsCubit>(
    () => AnnouncementsCubit(getIt<AnnouncementRepo>()),
  );
  getIt.registerFactory<ReminderCubit>(
    () => ReminderCubit(
      getIt<ReminderRepo>(),
      getIt<ReminderNotifier>(),
      getIt<AnnouncementTopic>(),
      getIt<FavoriteReminderSync>(),
    ),
  );
  getIt.registerLazySingleton<NotificationPromptStore>(
    () => NotificationPromptStore(),
  );
  getIt.registerFactory<NotificationAccessCubit>(
    () => NotificationAccessCubit(
      getStatus: getIt<GetNotificationStatusUseCase>(),
      requestPermission: getIt<RequestNotificationPermissionUseCase>(),
      openSettings: getIt<OpenNotificationSettingsUseCase>(),
      checkPermanentlyDenied: getIt<CheckNotificationPermanentlyDeniedUseCase>(),
      promptStore: getIt<NotificationPromptStore>(),
    ),
  );
  getIt.registerFactory<ViewingHistoryCubit>(
    () => ViewingHistoryCubit(getIt<ViewingHistoryRepo>()),
  );
  getIt.registerLazySingleton<InterstitialAdCubit>(() => InterstitialAdCubit());
}

// ── 8. Auth cubits ────────────────────────────────────────────────────────

void _registerAuthCubits() {
  // SessionCubit: simplified — no GetCurrentUserUseCase needed anymore.
  // Stream handles cold-start restore via AuthRepoImpl._initAuthState().
  getIt.registerLazySingleton<SessionCubit>(
    () => SessionCubit(
      signOutUseCase: getIt<SignOutUseCase>(),
      enableGuestModeUseCase: getIt<EnableGuestModeUseCase>(),
      disableGuestModeUseCase: getIt<DisableGuestModeUseCase>(),
      deleteUserAccountUseCase: getIt<DeleteUserAccountUseCase>(),
      getCurrentUserUseCase: getIt<GetCurrentUserUseCase>(),
    ),
  );
  getIt.registerFactory<LoginCubit>(
    () => LoginCubit(signInWithGoogleUseCase: getIt<SignInWithGoogleUseCase>()),
  );
}

// ── 9. Settings ───────────────────────────────────────────────────────────

void _registerSettings() {
  getIt.registerLazySingleton<GetIsFirstTimeUseCase>(
    () => GetIsFirstTimeUseCase(getIt<SettingsRepo>()),
  );
  getIt.registerLazySingleton<SetIsFirstTimeUseCase>(
    () => SetIsFirstTimeUseCase(getIt<SettingsRepo>()),
  );
  getIt.registerLazySingleton<SettingsCubit>(
    () => SettingsCubit(
      getIsFirstTimeUseCase: getIt<GetIsFirstTimeUseCase>(),
      setIsFirstTimeUseCase: getIt<SetIsFirstTimeUseCase>(),
    ),
  );
}

// ── 10. Router ────────────────────────────────────────────────────────────

void _registerRouter() {
  getIt.registerLazySingleton<AppRouters>(
    () => AppRouters(
      sessionCubit: getIt<SessionCubit>(),
      settingsCubit: getIt<SettingsCubit>(),
    ),
  );
  getIt.registerLazySingleton<GoRouter>(
    () => getIt<AppRouters>().createRouter(),
  );
}

// ── 11. Notification Settings ─────────────────────────────────────────────

void _registerNotificationSettings() {
  getIt.registerLazySingleton<NotificationSettingsRepo>(
    () => NotificationSettingsRepoImpl(),
  );
  getIt.registerLazySingleton<GetNotificationStatusUseCase>(
    () => GetNotificationStatusUseCase(getIt<NotificationSettingsRepo>()),
  );
  getIt.registerLazySingleton<RequestNotificationPermissionUseCase>(
    () =>
        RequestNotificationPermissionUseCase(getIt<NotificationSettingsRepo>()),
  );
  getIt.registerLazySingleton<OpenNotificationSettingsUseCase>(
    () => OpenNotificationSettingsUseCase(getIt<NotificationSettingsRepo>()),
  );
  getIt.registerLazySingleton<CheckNotificationPermanentlyDeniedUseCase>(
    () => CheckNotificationPermanentlyDeniedUseCase(
      getIt<NotificationSettingsRepo>(),
    ),
  );
  getIt.registerFactory<NotificationSettingsCubit>(
    () => NotificationSettingsCubit(
      getStatusUseCase: getIt<GetNotificationStatusUseCase>(),
      requestPermissionUseCase: getIt<RequestNotificationPermissionUseCase>(),
      openSettingsUseCase: getIt<OpenNotificationSettingsUseCase>(),
      checkPermanentlyDeniedUseCase:
          getIt<CheckNotificationPermanentlyDeniedUseCase>(),
    ),
  );
}
