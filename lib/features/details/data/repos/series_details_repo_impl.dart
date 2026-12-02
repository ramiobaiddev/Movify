import 'package:dartz/dartz.dart';
import 'package:movify/core/di/service_locator.dart';
import 'package:movify/core/errors/failure.dart';
import 'package:movify/core/network/api/services/api_service.dart';
import 'package:movify/core/pagination/domain/entites/page_result.dart';
import 'package:movify/core/types/domain_types.dart';
import 'package:movify/features/details/data/data_sources/remote/series/remote_series_details_data_source.dart';
import 'package:movify/features/details/domain/entites/series_details_entity.dart';
import 'package:movify/features/details/domain/entites/series_season_details_entitiy.dart';
import 'package:movify/features/details/domain/repo/series_details_repo.dart';
import 'package:movify/shared/data/cache/in_memory_cache.dart';
import 'package:movify/shared/domain/entites/series_entity.dart';

class SeriesDetailsRepoImpl implements SeriesDetailsRepo {
  final RemoteSeriesDetailsDataSource remoteSeriesDetailsDataSource;
  final String Function()? _getLanguage;

  SeriesDetailsRepoImpl({
    required this.remoteSeriesDetailsDataSource,
    String Function()? getLanguage,
  }) : _getLanguage = getLanguage;

  String get _lang => _getLanguage?.call() ?? getIt<ApiService>().language;

  final _seriesCache = InMemoryCache<SeriesDetailsEntity>(
    duration: const Duration(minutes: 30),
  );
  final _seasonCache = InMemoryCache<SeriesSeasonDetailsEntity>(
    duration: const Duration(minutes: 15),
  );
  final _seriesRecommendationCache = InMemoryCache<PageResult<SeriesEntity>>(
    duration: const Duration(minutes: 15),
  );
  final _seriesSimilarCache = InMemoryCache<PageResult<SeriesEntity>>(
    duration: const Duration(minutes: 15),
  );
  @override
  SeriesDetailsResult fetchSeriesDetails(int seriesId) async {
    final key = '$_lang-series-$seriesId';
    final cached = _seriesCache.get(key);
    if (cached != null) {
      return Right(cached);
    }
    try {
      final data = await remoteSeriesDetailsDataSource.fetchSeriesDetails(
        seriesId,
      );
      final entity = data.toEntity();
      _seriesCache.set(key, entity);
      return Right(entity);
    } catch (e) {
      return Left(ServerFailure(errorMessage: e.toString()));
    }
  }

  @override
  Future<Either<Failure, PageResult<SeriesEntity>>> fetchSeriesRecommendations(
    int id,
    int? page,
  ) async {
    final key = '$_lang-series_recommendations-$id-$page';
    final cached = _seriesRecommendationCache.get(key);
    if (cached != null) {
      return Right(cached);
    }
    try {
      final data = await remoteSeriesDetailsDataSource
          .fetchSeriesRecommendations(id, page);
      final entity = data.map((e) => e.toEntity());
      _seriesRecommendationCache.set(key, entity);
      return Right(entity);
    } catch (e) {
      return Left(ServerFailure(errorMessage: e.toString()));
    }
  }

  @override
  SeriesSeasonDetailsResult fetchSeriesSeasonDetails(
    int seriesId,
    int seasonNumber,
  ) async {
    final key = '$_lang-series_season-$seriesId-$seasonNumber';
    final cached = _seasonCache.get(key);
    if (cached != null) {
      return Right(cached);
    }
    try {
      final data = await remoteSeriesDetailsDataSource.fetchSeriesSeasonDetails(
        seriesId,
        seasonNumber,
      );
      final entity = data.toEntity();
      _seasonCache.set(key, entity);
      return Right(entity);
    } catch (e) {
      return Left(ServerFailure(errorMessage: e.toString()));
    }
  }

  @override
  Future<Either<Failure, PageResult<SeriesEntity>>> fetchSeriesSimilarItems(
    int id,
    int? page,
  ) async {
    final key = '$_lang-series_similar-$id-$page';
    final cached = _seriesSimilarCache.get(key);
    if (cached != null) {
      return Right(cached);
    }
    try {
      final data = await remoteSeriesDetailsDataSource.fetchSeriesSimilar(
        id,
        page,
      );
      final entity = data.map((e) => e.toEntity());
      _seriesSimilarCache.set(key, entity);
      return Right(entity);
    } catch (e) {
      return Left(ServerFailure(errorMessage: e.toString()));
    }
  }
}
