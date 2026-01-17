import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../core/config/app_config.dart';
import '../../features/movies/models/upcoming_movies_response.dart';
import '../../features/movies/models/search_movies_response.dart';
import '../../features/movies/models/movie_model.dart';

class MovieApiService {
  static const String baseUrl = 'https://api.themoviedb.org/3';
  static const String imageBaseUrl = 'https://image.tmdb.org/t/p/w500';

  Map<String, String> get _headers => {
        'Authorization': 'Bearer ${AppConfig.apiKey}',
        'Content-Type': 'application/json',
      };

  Future<UpcomingMoviesResponse> getUpcomingMovies({
    int page = 1,
    String language = 'en-US',
  }) async {
    try {
      final url = Uri.parse(
        '$baseUrl/movie/upcoming?language=$language&page=$page',
      );

      final response = await http.get(url, headers: _headers);

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body) as Map<String, dynamic>;
        return UpcomingMoviesResponse.fromJson(jsonData);
      } else {
        throw Exception('Failed to load upcoming movies: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching upcoming movies: $e');
    }
  }

  Future<SearchMoviesResponse> searchMovies({
    required String query,
    int page = 1,
    String language = 'en-US',
  }) async {
    try {
      final encodedQuery = Uri.encodeComponent(query);
      final url = Uri.parse(
        '$baseUrl/search/movie?query=$encodedQuery&language=$language&page=$page',
      );

      final response = await http.get(url, headers: _headers);

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body) as Map<String, dynamic>;
        return SearchMoviesResponse.fromJson(jsonData);
      } else {
        throw Exception('Failed to search movies: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error searching movies: $e');
    }
  }

  Future<MovieModel> getMovieDetails({
    required String movieId,
    String language = 'en-US',
  }) async {
    try {
      final url = Uri.parse(
        '$baseUrl/movie/$movieId?language=$language',
      );

      final response = await http.get(url, headers: _headers);

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body) as Map<String, dynamic>;
        return MovieModel.fromJson(jsonData);
      } else {
        throw Exception('Failed to load movie details: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching movie details: $e');
    }
  }
}
