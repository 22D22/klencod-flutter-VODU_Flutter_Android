import 'package:flutter/material.dart';
import '../models/movie.dart';
import 'movie_card.dart';

class MovieSection extends StatelessWidget {
  final String title;
  final List<Movie> movies;
  final ValueChanged<Movie> onTap;
  const MovieSection({super.key, required this.title, required this.movies, required this.onTap});

  @override
  Widget build(BuildContext context) {
    if (movies.isEmpty) return const SizedBox.shrink();
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Padding(padding: const EdgeInsets.fromLTRB(18, 20, 18, 12),
        child: Text(title, style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w900))),
      SizedBox(height: 226, child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 18),
        scrollDirection: Axis.horizontal,
        itemCount: movies.length,
        separatorBuilder: (_, __) => const SizedBox(width: 13),
        itemBuilder: (_, i) => MovieCard(movie: movies[i], onTap: () => onTap(movies[i])),
      )),
    ]);
  }
}
