// lib/core/network/tmdb/tmdb_content_api.dart

import 'package:dio/dio.dart';
import 'package:dio_cache_interceptor/dio_cache_interceptor.dart';
import 'package:movify/constants/constant.dart';
import 'package:movify/core/network/tmdb/tmdb_client.dart';
import 'package:movify/core/types/api_types.dart';

/// Unified content API for both movies and TV shows
/// Follows DRY principle - shared endpoints use type parameter
class TmdbContentApi {
  final TmdbClient client;

  TmdbContentApi(this.client);
  final int pageCacheCount = Constants.pageCacheCount;

  ApiResponse getItemsByKeyword({
    int page = 1,
    CancelToken? cancelToken,
    int keyword = 1,
    String type = 'movie',
  }) => client.get(
    'discover/$type',
    queryParams: {
      'with_keywords': keyword.toString(),
      'sort_by': 'vote_count.desc',
      'page': page.toString(),
    },
    cancelToken: cancelToken,
    overridePolicy: page <= pageCacheCount
        ? CachePolicy.request
        : CachePolicy.noCache,
  );

  /// `discover/{type}` with a ready-made query (see DiscoverQuery).
  ApiResponse discover({
    required String type,
    required Map<String, String> queryParams,
    required int page,
  }) => client.get(
    'discover/$type',
    queryParams: queryParams,
    overridePolicy: page <= pageCacheCount
        ? CachePolicy.request
        : CachePolicy.noCache,
  );

  ApiResponse getMovies({
    int page = 1,
    CancelToken? cancelToken,
    String endPoint = 'popular',
  }) => client.get(
    endPoint,
    queryParams: {'page': page.toString()},
    cancelToken: cancelToken,
    overridePolicy: page <= pageCacheCount
        ? CachePolicy.request
        : CachePolicy.noCache,
  );

  ApiResponse getTvShows({
    int page = 1,
    CancelToken? cancelToken,
    String endPoint = 'popular',
  }) => client.get(
    endPoint,
    queryParams: {'page': page.toString()},
    cancelToken: cancelToken,
    overridePolicy: page <= pageCacheCount
        ? CachePolicy.request
        : CachePolicy.noCache,
  );

  ApiResponse getItemCompanies({
    required String companyId,
    required String type,
    int page = 1,
    CancelToken? cancelToken,
  }) => client.get(
    'discover/$type',
    queryParams: {'with_companies': companyId, 'page': page.toString()},
    cancelToken: cancelToken,
    overridePolicy: page <= pageCacheCount
        ? CachePolicy.request
        : CachePolicy.noCache,
  );
}
