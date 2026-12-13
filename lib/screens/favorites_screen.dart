import 'package:flutter/material.dart';
import '../models/movie.dart';
import '../services/local_store.dart';
import '../theme.dart';
import '../widgets/movie_card.dart';
import 'details_screen.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});
  @override State<FavoritesScreen> createState() => _FavoritesScreenState();
}
class _FavoritesScreenState extends State<FavoritesScreen> {
  final store = LocalStore();
  late Future<List<Movie>> future;
  @override void initState() { super.initState(); future = store.favorites(); }
  @override Widget build(BuildContext context) => SafeArea(
    child: Padding(padding: const EdgeInsets.all(18), child: Column(
      crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('قائمتي', style: TextStyle(fontSize: 27, fontWeight: FontWeight.w900)),
        const SizedBox(height: 18),
        Expanded(child: FutureBuilder<List<Movie>>(
          future: future,
          builder: (_, snap) {
            if (!snap.hasData) return const Center(child: CircularProgressIndicator());
            final list = snap.data!;
            if (list.isEmpty) return const Center(child: Text('لم تضف أي عنوان إلى قائمتك بعد', style: TextStyle(color: VoduTheme.muted)));
            return GridView.builder(
              itemCount: list.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3, childAspectRatio: .52, crossAxisSpacing: 12, mainAxisSpacing: 14),
              itemBuilder: (_, i) => MovieCard(movie: list[i], onTap: () async {
                await Navigator.push(context, MaterialPageRoute(builder: (_) => DetailsScreen(movie: list[i])));
                if (mounted) setState(() => future = store.favorites());
              }),
            );
          },
        )),
      ],
    )),
  );
}
