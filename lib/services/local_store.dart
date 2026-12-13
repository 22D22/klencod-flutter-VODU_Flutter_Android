import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/movie.dart';

class LocalStore {
  static const _favorites = 'vodu_favorites_v1';
  static const _recent = 'vodu_recent_v1';

  Future<List<Movie>> _read(String key) async {
    final p = await SharedPreferences.getInstance();
    final raw = p.getString(key);
    if (raw == null) return [];
    try {
      return (jsonDecode(raw) as List).map((e) {
        final j = e as Map<String, dynamic>;
        return Movie(
          id: j['id'], title: j['title'], overview: j['overview'] ?? '',
          posterPath: j['posterPath'] ?? '', backdropPath: j['backdropPath'] ?? '',
          releaseDate: j['releaseDate'] ?? '', rating: (j['rating'] as num).toDouble(),
          isTv: j['isTv'] ?? false,
        );
      }).toList();
    } catch (_) { return []; }
  }

  Map<String, dynamic> _json(Movie m) => {
    'id': m.id, 'title': m.title, 'overview': m.overview,
    'posterPath': m.posterPath, 'backdropPath': m.backdropPath,
    'releaseDate': m.releaseDate, 'rating': m.rating, 'isTv': m.isTv,
  };

  Future<List<Movie>> favorites() => _read(_favorites);
  Future<List<Movie>> recent() => _read(_recent);

  Future<void> toggleFavorite(Movie movie) async {
    final p = await SharedPreferences.getInstance();
    final list = await favorites();
    final exists = list.any((m) => m.id == movie.id && m.isTv == movie.isTv);
    if (exists) {
      list.removeWhere((m) => m.id == movie.id && m.isTv == movie.isTv);
    } else {
      list.insert(0, movie);
    }
    await p.setString(_favorites, jsonEncode(list.map(_json).toList()));
  }

  Future<bool> isFavorite(Movie m) async =>
    (await favorites()).any((x) => x.id == m.id && x.isTv == m.isTv);

  Future<void> addRecent(Movie m) async {
    final p = await SharedPreferences.getInstance();
    final list = await recent();
    list.removeWhere((x) => x.id == m.id && x.isTv == m.isTv);
    list.insert(0, m);
    if (list.length > 30) list.removeRange(30, list.length);
    await p.setString(_recent, jsonEncode(list.map(_json).toList()));
  }
}
