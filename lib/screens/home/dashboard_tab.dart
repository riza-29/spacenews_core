import 'package:flutter/material.dart';
import '../../models/article.dart';
import '../../services/news_service.dart';
import '../../widgets/news_card.dart';
import '../detail_screen.dart';

class DashboardTab extends StatefulWidget {
  const DashboardTab({super.key});

  @override
  State<DashboardTab> createState() => _DashboardTabState();
}

class _DashboardTabState extends State<DashboardTab> {
  final _newsService = NewsService();
  late Future<List<Article>> _futureArticles;

  @override
  void initState() {
    super.initState();
    _futureArticles = _newsService.fetchArticles();
  }

  Future<void> _refresh() async {
    setState(() {
      _futureArticles = _newsService.fetchArticles();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('SpaceNews Core'), centerTitle: true),
      body: FutureBuilder<List<Article>>(
        future: _futureArticles,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Gagal memuat berita: ${snapshot.error}'));
          }

          final articles = snapshot.data ?? [];
          if (articles.isEmpty) {
            return const Center(child: Text('Tidak ada berita'));
          }

          final headline = articles.first;
          final rest = articles.skip(1).toList();

          return RefreshIndicator(
            onRefresh: _refresh,
            child: ListView(
              children: [
                // Banner headline news
                GestureDetector(
                  onTap: () => _openDetail(headline),
                  child: Container(
                    margin: const EdgeInsets.all(16),
                    height: 200,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      image: headline.imageUrl.isNotEmpty
                          ? DecorationImage(
                              image: NetworkImage(headline.imageUrl),
                              fit: BoxFit.cover,
                            )
                          : null,
                      color: Colors.grey.shade300,
                    ),
                    alignment: Alignment.bottomLeft,
                    padding: const EdgeInsets.all(16),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      color: Colors.black54,
                      child: Text(
                        headline.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                    ),
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: Text('Berita Lainnya', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                ),
                const SizedBox(height: 8),
                ...rest.map((a) => NewsCard(article: a, onTap: () => _openDetail(a))),
                const SizedBox(height: 16),
              ],
            ),
          );
        },
      ),
    );
  }

  void _openDetail(Article article) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => DetailScreen(article: article)));
  }
}
