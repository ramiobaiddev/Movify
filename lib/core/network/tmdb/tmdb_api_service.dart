// lib/core/network/tmdb/tmdb_api_service.dart
import 'package:movify/core/network/dio/dio_client.dart';
import 'package:movify/core/network/tmdb/tmdb_client.dart';
import 'package:movify/core/network/tmdb/tmdb_config.dart';
import 'package:movify/core/network/tmdb/tmdb_content_api.dart';
import 'package:movify/core/network/tmdb/tmdb_details_api.dart';
import 'package:movify/core/network/tmdb/tmdb_people_api.dart';
import 'package:movify/core/network/tmdb/tmdb_search_api.dart';

/// Main TMDB API service that aggregates all domain-specific APIs
class TmdbApiService {
  final TmdbClient _client;

  // Domain-specific API services
  late final TmdbContentApi content; // Unified for movies & TV
  late final TmdbSearchApi search;
  late final TmdbDetailsApi details;
  late final TmdbPeopleApi people;

  TmdbApiService({required DioClient dioClient, required String language})
    : _client = TmdbClient(dioClient: dioClient, language: language) {
    content = TmdbContentApi(_client);
    search = TmdbSearchApi(_client);
    details = TmdbDetailsApi(_client);
    people = TmdbPeopleApi(_client);
  }

  String get language => _client.language;

  void updateLanguage(String language) {
    _client.updateLanguage(language);
  }

  static String get baseUrl => TmdbConfig.baseUrl;
}
