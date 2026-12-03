import 'package:dio/dio.dart';
import 'package:dio_cache_interceptor/dio_cache_interceptor.dart';
import 'package:movify/core/network/dio/dio_client.dart';
import 'package:movify/core/network/tmdb/tmdb_config.dart';
import 'package:movify/core/types/api_types.dart';

/// TMDB HTTP client that builds localized URLs and runs cached GET requests.
class TmdbClient {
  TmdbClient({
    required this.dioClient,
    required String language,
    this.baseUrl = TmdbConfig.baseUrl,
  }) : _language = language;

  final DioClient dioClient;
  final String baseUrl;
  String _language;

  String get language => _language;

  void updateLanguage(String language) {
    _language = language;
  }

  /// Build URL with base URL, default params, query params, and active language.
  String buildUrl(
    String path, {
    Map<String, dynamic>? queryParams,
    Map<String, dynamic>? defaultParams,
  }) {
    final defaults = defaultParams ?? TmdbConfig.defaultParams;
    final merged = <String, String>{
      for (final e in defaults.entries)
        if (e.value != null) e.key: e.value.toString(),
      if (queryParams != null)
        for (final e in queryParams.entries)
          if (e.value != null) e.key: e.value.toString(),
      'language': _language,
    };

    return Uri.parse('$baseUrl/$path').replace(queryParameters: merged).toString();
  }

  /// Generic GET request with caching support.
  Future<JsonMap> get(
    String path, {
    Map<String, dynamic>? queryParams,
    Map<String, dynamic>? defaultParams,
    CancelToken? cancelToken,
    CachePolicy? overridePolicy,
  }) async {
    final requestOptions = dioClient.cacheRequestOptions(
      overridePolicy: overridePolicy,
    );

    final url = buildUrl(
      path,
      queryParams: queryParams,
      defaultParams: defaultParams,
    );

    final response = await dioClient.dio.get<JsonMap>(
      url,
      cancelToken: cancelToken,
      options: requestOptions,
    );

    final data = response.data;
    if (data == null) {
      throw DioException(
        requestOptions: response.requestOptions,
        response: response,
        type: DioExceptionType.badResponse,
        message: 'Response body was null',
      );
    }

    return data;
  }
}
