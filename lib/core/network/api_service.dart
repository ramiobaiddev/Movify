// api_service.dart
import 'package:movify/core/network/dio/dio_client.dart';
import 'package:movify/core/network/tmdb/tmdb_api_service.dart';
import 'package:movify/core/network/tmdb/tmdb_config.dart';

class ApiService {
  final DioClient dioClient;
  late final TmdbApiService tmdb;

  ApiService({required this.dioClient, required String language}) {
    tmdb = TmdbApiService(dioClient: dioClient, language: language);
  }

  String get language => tmdb.language;

  void updateLanguage(String language) {
    tmdb.updateLanguage(language);
  }

  static String get baseUrl => TmdbConfig.baseUrl;
}
