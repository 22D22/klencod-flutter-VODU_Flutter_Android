import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../models/movie.dart';
import '../theme.dart';

class MovieCard extends StatelessWidget {
  final Movie movie;
  final VoidCallback onTap;
  const MovieCard({super.key, required this.movie, required this.onTap});

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: SizedBox(
      width: 126,
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(14),
          child: AspectRatio(aspectRatio: 2 / 3, child: movie.posterUrl.isEmpty
            ? Container(color: VoduTheme.panel2, child: const Icon(Icons.movie, size: 36))
            : CachedNetworkImage(imageUrl: movie.posterUrl, fit: BoxFit.cover,
              placeholder: (_, __) => Container(color: VoduTheme.panel2),
              errorWidget: (_, __, ___) => Container(color: VoduTheme.panel2,
                child: const Icon(Icons.broken_image_outlined)))),
        ),
        const SizedBox(height: 8),
        Text(movie.title, maxLines: 1, overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
        const SizedBox(height: 3),
        Row(children: [
          const Icon(Icons.star_rounded, color: Colors.amber, size: 14),
          const SizedBox(width: 3),
          Text(movie.rating.toStringAsFixed(1),
            style: const TextStyle(color: VoduTheme.muted, fontSize: 11)),
          const SizedBox(width: 7),
          Text(movie.year, style: const TextStyle(color: VoduTheme.muted, fontSize: 11)),
        ]),
      ]),
    ),
  );
}
