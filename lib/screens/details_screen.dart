import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../models/movie.dart';
import '../services/local_store.dart';
import '../theme.dart';

class DetailsScreen extends StatefulWidget {
  final Movie movie;
  const DetailsScreen({super.key, required this.movie});
  @override State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  final store = LocalStore();
  bool favorite = false;
  bool busy = true;

  @override void initState() {
    super.initState();
    store.isFavorite(widget.movie).then((v) {
      if (mounted) setState(() { favorite = v; busy = false; });
    });
    store.addRecent(widget.movie);
  }

  Future<void> toggle() async {
    await store.toggleFavorite(widget.movie);
    if (mounted) setState(() => favorite = !favorite);
  }

  @override
  Widget build(BuildContext context) {
    final m = widget.movie;
    return Scaffold(
      body: CustomScrollView(slivers: [
        SliverAppBar(
          expandedHeight: 330, pinned: true, backgroundColor: VoduTheme.bg,
          actions: [IconButton(onPressed: busy ? null : toggle,
            icon: Icon(favorite ? Icons.bookmark : Icons.bookmark_border,
              color: favorite ? VoduTheme.accent : Colors.white))],
          flexibleSpace: FlexibleSpaceBar(
            background: Stack(fit: StackFit.expand, children: [
              if (m.backdropUrl.isNotEmpty) CachedNetworkImage(imageUrl: m.backdropUrl, fit: BoxFit.cover),
              const DecoratedBox(decoration: BoxDecoration(
                gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter,
                  colors: [Colors.black26, VoduTheme.bg], stops: [.25, 1]))),
              Positioned(left: 20, right: 20, bottom: 24, child: Text(m.title,
                style: const TextStyle(fontSize: 30, fontWeight: FontWeight.w900))),
            ]),
          ),
        ),
        SliverToBoxAdapter(child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              _tag(m.isTv ? 'مسلسل' : 'فيلم'),
              const SizedBox(width: 8), _tag(m.year),
              const SizedBox(width: 8),
              _tag('★ ${m.rating.toStringAsFixed(1)}'),
            ]),
            const SizedBox(height: 22),
            const Text('القصة', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Text(m.overview.isEmpty ? 'لا يوجد وصف متاح لهذا العنوان.' : m.overview,
              style: const TextStyle(color: VoduTheme.muted, height: 1.7, fontSize: 15)),
            const SizedBox(height: 28),
            SizedBox(width: double.infinity, child: FilledButton.icon(
              onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('أضف مصدر تشغيل مرخّص لتمكين المشاهدة.'))),
              icon: const Icon(Icons.play_arrow_rounded), label: const Text('مشاهدة'),
            )),
            const SizedBox(height: 12),
            SizedBox(width: double.infinity, child: OutlinedButton.icon(
              onPressed: toggle,
              icon: Icon(favorite ? Icons.bookmark_remove : Icons.bookmark_add),
              label: Text(favorite ? 'إزالة من قائمتي' : 'إضافة إلى قائمتي'),
            )),
          ]),
        )),
      ]),
    );
  }

  Widget _tag(String text) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
    decoration: BoxDecoration(color: VoduTheme.panel2, borderRadius: BorderRadius.circular(20)),
    child: Text(text, style: const TextStyle(fontWeight: FontWeight.w600)),
  );
}
