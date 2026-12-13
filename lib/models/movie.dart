class Movie {
  final int id;
  final String title;
  final String overview;
  final String posterPath;
  final String backdropPath;
  final String releaseDate;
  final double rating;
  final bool isTv;

  const Movie({
    required this.id, required this.title, required this.overview,
    required this.posterPath, required this.backdropPath,
    required this.releaseDate, required this.rating, this.isTv = false,
  });

  factory Movie.fromJson(Map<String, dynamic> j, {bool tv = false}) => Movie(
    id: j['id'] ?? 0,
    title: (tv ? j['name'] : j['title']) ?? 'Untitled',
    overview: j['overview'] ?? '',
    posterPath: j['poster_path'] ?? '',
    backdropPath: j['backdrop_path'] ?? '',
    releaseDate: (tv ? j['first_air_date'] : j['release_date']) ?? '',
    rating: (j['vote_average'] as num?)?.toDouble() ?? 0,
    isTv: tv,
  );

  String get posterUrl => posterPath.isEmpty ? '' :
    'https://image.tmdb.org/t/p/w500$posterPath';
  String get backdropUrl => backdropPath.isEmpty ? '' :
    'https://image.tmdb.org/t/p/w1280$backdropPath';
  String get year => releaseDate.length >= 4 ? releaseDate.substring(0, 4) : '—';
}
