import 'package:flutter/material.dart';
import '../models/movie.dart';
import '../models/movie_detail.dart';
import '../services/movie_service.dart';

class MovieProvider extends ChangeNotifier {
  final MovieApiService _apiService = MovieApiService();

  List<Movie> _movies = [];
  bool _isLoading = false;
  String _errorMessage = '';

  List<Movie> get movies => _movies;
  bool get isLoading => _isLoading;
  String get errorMessage => _errorMessage;

  Future<void> searchMovies(String query) async {
    if (query.isEmpty) return;

    _isLoading = true;
    _errorMessage = '';
    notifyListeners();

    _movies = await _apiService.searchMovies(query);

    _isLoading = false;
    if (_movies.isEmpty) {
      _errorMessage = 'No movies found';
    }
    notifyListeners();
  }

  Future<MovieDetail?> getMovieDetails(String imdbId) async {
    return await _apiService.getMovieDetails(imdbId);
  }
}
