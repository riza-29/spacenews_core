import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/article.dart';

class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  String _favId(String uid, int articleId) => '${uid}_$articleId';

  Future<void> addFavorite(String uid, Article article) async {
    await _firestore.collection('favorites').doc(_favId(uid, article.id)).set({
      'userId': uid,
      'articleId': article.id,
      'title': article.title,
      'imageUrl': article.imageUrl,
      'newsSite': article.newsSite,
      'summary': article.summary,
      'url': article.url,
      'publishedAt': article.publishedAt,
    });
  }

  Future<void> removeFavorite(String uid, int articleId) async {
    await _firestore.collection('favorites').doc(_favId(uid, articleId)).delete();
  }

  Future<bool> isFavorite(String uid, int articleId) async {
    final doc = await _firestore.collection('favorites').doc(_favId(uid, articleId)).get();
    return doc.exists;
  }

  // Real-time stream untuk Halaman Favorite
  Stream<QuerySnapshot> getFavoritesStream(String uid) {
    return _firestore
        .collection('favorites')
        .where('userId', isEqualTo: uid)
        .snapshots();
  }

  Future<DocumentSnapshot> getUserProfile(String uid) {
    return _firestore.collection('users').doc(uid).get();
  }
}
