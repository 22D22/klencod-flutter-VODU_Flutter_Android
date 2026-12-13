import 'dart:async';
import 'package:flutter/material.dart';
import '../models/movie.dart';
import '../services/movie_api.dart';
import '../theme.dart';
import '../widgets/movie_card.dart';
import 'details_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});
  @override State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final api = MovieApi();
  final controller = TextEditingController();
  Timer? debounce;
  List<Movie> results = [];
  bool loading = false;
  String? error;

  void search(String q) {
    debounce?.cancel();
    if (q.trim().isEmpty) { setState(() { results = []; error = null; }); return; }
    debounce = Timer(const Duration(milliseconds: 450), () async {
      setState(() { loading = true; error = null; });
      try {
        final data = await api.search(q.trim());
        if (mounted) setState(() { results = data; loading = false; });
      } catch (e) {
        if (mounted) setState(() { loading = false; error = e.toString(); });
      }
    });
  }

  @override void dispose() { debounce?.cancel(); controller.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) => SafeArea(child: Padding(
    padding: const EdgeInsets.fromLTRB(18, 18, 18, 0),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('اكتشف', style: TextStyle(fontSize: 27, fontWeight: FontWeight.w900)),
      const SizedBox(height: 16),
      TextField(controller: controller, onChanged: search,
        decoration: const InputDecoration(prefixIcon: Icon(Icons.search), hintText: 'ابحث عن فيلم أو مسلسل...')),
      const SizedBox(height: 18),
      if (loading) const LinearProgressIndicator(),
      if (error != null) Text(error!, style: const TextStyle(color: Colors.redAccent)),
      Expanded(child: results.isEmpty
        ? Center(child: Text(controller.text.isEmpty ? 'ابحث عن عنوانك المفضل' : 'لا توجد نتائج',
            style: const TextStyle(color: VoduTheme.muted)))
        : GridView.builder(
          itemCount: results.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3, childAspectRatio: .52, crossAxisSpacing: 12, mainAxisSpacing: 14),
          itemBuilder: (_, i) => MovieCard(movie: results[i], onTap: () => Navigator.push(
            context, MaterialPageRoute(builder: (_) => DetailsScreen(movie: results[i])))),
        )),
    ]),
  ));
}
