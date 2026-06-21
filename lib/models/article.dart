class Article {
  final int id;
  final String title;
  final String url;
  final String imageUrl;
  final String newsSite;
  final String summary;
  final String publishedAt;

  Article({
    required this.id,
    required this.title,
    required this.url,
    required this.imageUrl,
    required this.newsSite,
    required this.summary,
    required this.publishedAt,
  });

  factory Article.fromJson(Map<String, dynamic> json) {
    return Article(
      id: json['id'] ?? 0,
      title: json['title'] ?? '-',
      url: json['url'] ?? '',
      imageUrl: json['image_url'] ?? '',
      newsSite: json['news_site'] ?? '-',
      summary: json['summary'] ?? '-',
      publishedAt: json['published_at'] ?? '',
    );
  }

  // Dipakai saat ambil data dari Firestore (koleksi favorites)
  factory Article.fromMap(Map<String, dynamic> map) {
    return Article(
      id: map['articleId'] ?? 0,
      title: map['title'] ?? '-',
      url: map['url'] ?? '',
      imageUrl: map['imageUrl'] ?? '',
      newsSite: map['newsSite'] ?? '-',
      summary: map['summary'] ?? '-',
      publishedAt: map['publishedAt'] ?? '',
    );
  }
}
