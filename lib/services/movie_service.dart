import 'package:dio/dio.dart';
import '../models/movie.dart';
import '../models/movie_detail.dart';

class MovieApiService {
  final Dio _dio = Dio();
  // Free API key from OMDB - Get yours at: http://www.omdbapi.com/apikey.aspx
  final String apiKey = '47cb47d2'; // User provided key
  final String baseUrl = 'https://www.omdbapi.com/';

  Future<List<Movie>> searchMovies(String query) async {
    try {
      final response = await _dio.get(
        baseUrl,
        queryParameters: {'apikey': apiKey, 's': query, 'type': 'movie'},
      );

      if (response.data['Response'] == 'True') {
        List<dynamic> results = response.data['Search'];
        return results.map((json) => Movie.fromJson(json)).toList();
      }
      return [];
    } catch (e) {
      print('Error searching movies: $e');
      return [];
    }
  }

  Future<MovieDetail?> getMovieDetails(String imdbId) async {
    try {
      final response = await _dio.get(
        baseUrl,
        queryParameters: {'apikey': apiKey, 'i': imdbId, 'plot': 'full'},
      );

      if (response.data['Response'] == 'True') {
        return MovieDetail.fromJson(response.data);
      }
      return null;
    } catch (e) {
      print('Error getting movie details: $e');
      return null;
    }
  }
}
