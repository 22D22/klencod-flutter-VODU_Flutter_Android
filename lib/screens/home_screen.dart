import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../models/movie.dart';
import '../services/movie_api.dart';
import '../services/local_store.dart';
import '../theme.dart';
import '../widgets/movie_section.dart';
import 'details_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final api = MovieApi();
  final store = LocalStore();
  late Future<List<List<Movie>>> future;
  @override void initState() { super.initState(); future = _load(); }

  Future<List<List<Movie>>> _load() async {
    final results = await Future.wait([
      api.trending(), api.popular(), api.topRated(), api.series(),
    ]);
    return results;
  }

  void open(Movie m) => Navigator.push(context, MaterialPageRoute(
    builder: (_) => DetailsScreen(movie: m)));

  @override
  Widget build(BuildContext context) => SafeArea(
    child: FutureBuilder<List<List<Movie>>>(
      future: future,
      builder: (context, snap) {
        if (snap.hasError) return _error(snap.error.toString());
        if (!snap.hasData) return const Center(child: CircularProgressIndicator());
        final lists = snap.data!;
        final hero = lists[0].isNotEmpty ? lists[0].first : null;
        return RefreshIndicator(
          onRefresh: () async => setState(() => future = _load()),
          child: CustomScrollView(slivers: [
            SliverToBoxAdapter(child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 10),
              child: Row(children: [
                const Text('VODU', style: TextStyle(fontSize: 27, fontWeight: FontWeight.w900, letterSpacing: 3, color: VoduTheme.accent)),
                const Spacer(),
                IconButton(onPressed: () {}, icon: const Icon(Icons.cast_rounded)),
                const CircleAvatar(radius: 17, backgroundColor: VoduTheme.panel2, child: Icon(Icons.person_outline, size: 19)),
              ]),
            )),
            if (hero != null) SliverToBoxAdapter(child: _hero(hero)),
            SliverToBoxAdapter(child: MovieSection(title: 'الأكثر رواجاً', movies: lists[0], onTap: open)),
            SliverToBoxAdapter(child: MovieSection(title: 'أفلام شائعة', movies: lists[1], onTap: open)),
            SliverToBoxAdapter(child: MovieSection(title: 'الأعلى تقييماً', movies: lists[2], onTap: open)),
            SliverToBoxAdapter(child: MovieSection(title: 'مسلسلات', movies: lists[3], onTap: open)),
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
          ]),
        );
      },
    ),
  );

  Widget _hero(Movie m) => GestureDetector(
    onTap: () => open(m),
    child: Container(
      height: 390, margin: const EdgeInsets.fromLTRB(16, 8, 16, 4),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(24), color: VoduTheme.panel2,
        image: m.backdropUrl.isEmpty ? null : DecorationImage(
          image: CachedNetworkImageProvider(m.backdropUrl), fit: BoxFit.cover)),
      child: Container(
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(24),
          gradient: const LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter,
            colors: [Colors.black12, Colors.black87], stops: [0.25, 1])),
        padding: const EdgeInsets.all(20),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Align(alignment: Alignment.topRight, child: Chip(label: Text('اختيار VODU'))),
          const Spacer(),
          Text(m.title, maxLines: 2, overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w900)),
          const SizedBox(height: 8),
          Text('${m.year}  •  ★ ${m.rating.toStringAsFixed(1)}',
            style: const TextStyle(color: Colors.white70)),
          const SizedBox(height: 14),
          FilledButton.icon(onPressed: () => open(m),
            icon: const Icon(Icons.play_arrow_rounded), label: const Text('التفاصيل')),
        ]),
      ),
    ),
  );

  Widget _error(String message) => Center(child: Padding(
    padding: const EdgeInsets.all(28),
    child: Column(mainAxisSize: MainAxisSize.min, children: [
      const Icon(Icons.cloud_off_rounded, size: 54, color: VoduTheme.accent),
      const SizedBox(height: 14),
      const Text('لم نتمكن من تحميل الأفلام', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      const SizedBox(height: 8),
      Text(message, textAlign: TextAlign.center, style: const TextStyle(color: VoduTheme.muted)),
      const SizedBox(height: 14),
      FilledButton(onPressed: () => setState(() => future = _load()), child: const Text('إعادة المحاولة')),
    ]),
  ));
}
