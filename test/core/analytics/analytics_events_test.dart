import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:movify/core/domain/use_cases/no_params.dart';
import 'package:movify/core/errors/failure.dart';
import 'package:movify/core/utils/enums/content_type.dart';
import 'package:movify/features/auth/domain/entities/user_entity.dart';
import 'package:movify/features/auth/domain/use_cases/sign_in_with_google_use_case.dart';
import 'package:movify/features/auth/presentation/cubits/login_cubit.dart';
import 'package:movify/features/auth/presentation/cubits/session_state.dart';
import 'package:movify/features/favorite/domain/entities/favorite_entity.dart';
import 'package:movify/features/favorite/domain/use_cases/add_favorite_use_case.dart';
import 'package:movify/features/favorite/domain/use_cases/get_favorite_use_case.dart';
import 'package:movify/features/favorite/domain/use_cases/merge_guest_favorites_use_case.dart';
import 'package:movify/features/favorite/domain/use_cases/pull_cloud_favorites_use_case.dart';
import 'package:movify/features/favorite/domain/use_cases/remove_favorite_use_case.dart';
import 'package:movify/features/favorite/presentation/cubits/favorite_cubit.dart';
import 'package:movify/features/favorite/presentation/cubits/favorite_state.dart';
import 'package:movify/features/reminders/presentation/cubit/notification_access_cubit.dart';

import '../../features/reminders/notification_access_fakes.dart';
import '../../helpers/recording_analytics.dart';

class MockSignInWithGoogleUseCase extends Mock
    implements SignInWithGoogleUseCase {}

class MockMergeGuestFavoritesUseCase extends Mock
    implements MergeGuestFavoritesUseCase {}

class MockPullCloudFavoritesUseCase extends Mock
    implements PullCloudFavoritesUseCase {}

class MockGetFavoritesUseCase extends Mock implements GetFavoritesUseCase {}

class MockAddFavoriteUseCase extends Mock implements AddFavoriteUseCase {}

class MockRemoveFavoriteUseCase extends Mock implements RemoveFavoriteUseCase {}

class FakeNoParams extends Fake implements NoParams {}

FavoriteEntity _favorite(int id) => FavoriteEntity(
  specificId: id,
  tmbdId: id,
  title: 'Title $id',
  posterImage: '/p.jpg',
  backdropImage: '/b.jpg',
  contentType: ContentType.movies,
  date: '2020-01-01',
  rating: 7,
  genres: const [],
);

void main() {
  late RecordingAnalytics analytics;

  setUpAll(() {
    registerFallbackValue(FakeNoParams());
    registerFallbackValue(_favorite(0));
    registerFallbackValue(ContentType.movies);
  });

  setUp(() => analytics = RecordingAnalytics());

  group('login', () {
    late MockSignInWithGoogleUseCase signIn;
    late LoginCubit cubit;

    setUp(() {
      signIn = MockSignInWithGoogleUseCase();
      cubit = LoginCubit(signInWithGoogleUseCase: signIn, analytics: analytics);
    });
    tearDown(() => cubit.close());

    test('a successful Google sign-in is reported', () async {
      when(() => signIn(any())).thenAnswer(
        (_) async => Right(
          UserEntity(
            uid: '1',
            displayName: 'Rami',
            email: 'rami@example.com',
            isEmailVerified: true,
            photoUrl: '',
            isGuest: false,
            createdAt: DateTime(2026),
          ),
        ),
      );

      await cubit.signInWithGoogle();

      expect(analytics.events, ['login:google']);
    });

    test('a failed or cancelled sign-in is not reported', () async {
      when(
        () => signIn(any()),
      ).thenAnswer((_) async => const Left(CancelledFailure()));
      await cubit.signInWithGoogle();

      when(
        () => signIn(any()),
      ).thenAnswer((_) async => const Left(ServerFailure(errorMessage: 'x')));
      await cubit.signInWithGoogle();

      expect(analytics.events, isEmpty);
    });
  });

  group('favorites', () {
    late MockAddFavoriteUseCase add;
    late MockRemoveFavoriteUseCase remove;
    late StreamController<SessionState> sessions;
    late FavoriteCubit cubit;

    Future<void> build(List<FavoriteEntity> saved) async {
      final get = MockGetFavoritesUseCase();
      when(
        () => get(
          userId: any(named: 'userId'),
          contentType: any(named: 'contentType'),
        ),
      ).thenAnswer((_) async => Right(saved));
      cubit = FavoriteCubit(
        mergeGuestFavoritesUseCase: MockMergeGuestFavoritesUseCase(),
        pullCloudFavoritesUseCase: MockPullCloudFavoritesUseCase(),
        getFavoritesUseCase: get,
        addFavoriteUseCase: add,
        removeFavoriteUseCase: remove,
        sessionStream: sessions.stream,
        initialSessionState: SessionGuest(user: UserEntity.guest()),
        analytics: analytics,
      );
      await cubit.stream.firstWhere((state) => state is FavoriteLoaded);
    }

    setUp(() {
      add = MockAddFavoriteUseCase();
      remove = MockRemoveFavoriteUseCase();
      sessions = StreamController<SessionState>.broadcast();
    });
    tearDown(() async {
      await cubit.close();
      await sessions.close();
    });

    test('adding a favorite is reported', () async {
      when(() => add(any())).thenAnswer((_) async => const Right(unit));
      await build([]);

      await cubit.toggleFavorite(_favorite(5));

      expect(analytics.events, ['favorite:movie:5:true']);
    });

    test('removing a favorite is reported', () async {
      when(
        () => remove(
          specificId: any(named: 'specificId'),
          contentType: any(named: 'contentType'),
          userId: any(named: 'userId'),
        ),
      ).thenAnswer((_) async => const Right(unit));
      await build([_favorite(5)]);

      await cubit.toggleFavorite(_favorite(5));

      expect(analytics.events, ['favorite:movie:5:false']);
    });

    test('a write that fails and is rolled back is not reported', () async {
      when(
        () => add(any()),
      ).thenAnswer((_) async => const Left(ServerFailure(errorMessage: 'x')));
      await build([]);

      await cubit.toggleFavorite(_favorite(5));

      expect(analytics.events, isEmpty);
    });
  });

  group('notification prompt result', () {
    NotificationAccessCubit build({
      required FakeSettingsRepo repo,
      MemoryPromptStore? store,
    }) => accessCubit(repo: repo, store: store, analytics: analytics);

    test('allowing in the system dialog is reported as granted', () async {
      final repo = FakeSettingsRepo(granted: false)..canGrant = true;
      final cubit = build(repo: repo);
      await cubit.shouldPrompt(force: true);

      await cubit.allow();
      cubit.dismissed();

      expect(analytics.events, ['prompt:granted:true']);
    });

    test('refusing in the system dialog is reported as denied', () async {
      final cubit = build(repo: FakeSettingsRepo(granted: false));
      await cubit.shouldPrompt(force: false);

      await cubit.allow();

      expect(analytics.events, ['prompt:denied:false']);
    });

    test('sending the user to settings is reported', () async {
      final repo = FakeSettingsRepo(granted: false, permanentlyDenied: true);
      final cubit = build(repo: repo);
      await cubit.shouldPrompt(force: true);
      await cubit.refresh();

      await cubit.allow();

      expect(analytics.events, ['prompt:opened_settings:true']);
    });

    test('closing the sheet unanswered is reported as dismissed', () async {
      final cubit = build(repo: FakeSettingsRepo(granted: false));
      await cubit.shouldPrompt(force: true);

      cubit.dismissed();

      expect(analytics.events, ['prompt:dismissed:true']);
    });

    test('a new prompt can be answered again after one was answered', () async {
      final store = MemoryPromptStore();
      final cubit = build(repo: FakeSettingsRepo(granted: false), store: store);
      await cubit.shouldPrompt(force: true);
      cubit.dismissed();
      await cubit.shouldPrompt(force: true);
      cubit.dismissed();

      expect(analytics.events, ['prompt:dismissed:true', 'prompt:dismissed:true']);
    });
  });
}
