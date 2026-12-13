import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/movie.dart';

class MovieApi {
  // Create a TMDB API Read Access Token and add it with --dart-define.
  // Example: flutter run --dart-define=TMDB_TOKEN=YOUR_READ_ACCESS_TOKEN
  static const token = String.fromEnvironment('TMDB_TOKEN');
  static const base = 'https://api.themoviedb.org/3';

  Future<List<Movie>> _get(String path, {Map<String, String>? query, bool tv = false}) async {
    if (token.isEmpty) {
      throw Exception('Add your TMDB_TOKEN using --dart-define to load live titles.');
    }
    final uri = Uri.parse('$base$path').replace(queryParameters: query);
    final response = await http.get(uri, headers: {
      'Authorization': 'Bearer $token',
      'accept': 'application/json',
    }).timeout(const Duration(seconds: 20));
    if (response.statusCode != 200) {
      throw Exception('Movie service returned ${response.statusCode}.');
    }
    final data = jsonDecode(response.body) as Map<String, dynamic>;
    return (data['results'] as List? ?? [])
      .map((e) {
        final item = e as Map<String, dynamic>;
        final isTv = tv || item['media_type'] == 'tv';
        return Movie.fromJson(item, tv: isTv);
      }).toList();
  }

  Future<List<Movie>> trending() => _get('/trending/movie/week');
  Future<List<Movie>> popular() => _get('/movie/popular');
  Future<List<Movie>> topRated() => _get('/movie/top_rated');
  Future<List<Movie>> series() => _get('/tv/popular', tv: true);
  Future<List<Movie>> search(String q) => _get('/search/multi',
    query: {'query': q, 'include_adult': 'false'}).then(
      (items) => items.where((m) => m.posterPath.isNotEmpty).toList());
}
