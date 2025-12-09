import 'package:cloud_firestore/cloud_firestore.dart';

class NewsService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Nama collection di Firestore
  final String _collection = "news";

  /// Read All News
  Stream<List<Map<String, dynamic>>> getNews() {
    return _db
        .collection(_collection)
        .orderBy('created_at', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs.map((doc) {
              final data = doc.data();
              data['id'] = doc.id; // Simpan ID untuk update/delete
              return data;
            }).toList());
  }

  /// Add / Create News
  Future<void> addNews({
    required String title,
    required String category,
    required String content,
    required String imageUrl,
    String date = "Today",
  }) async {
    await _db.collection(_collection).add({
      "title": title,
      "category": category,
      "content": content,
      "imageUrl": imageUrl,
      "date": date,
      "created_at": FieldValue.serverTimestamp(),
    });
  }

  /// Update News
  Future<void> updateNews({
    required String id,
    String? title,
    String? category,
    String? content,
    String? imageUrl,
    String? date,
  }) async {
    await _db.collection(_collection).doc(id).update({
      if (title != null) "title": title,
      if (category != null) "category": category,
      if (content != null) "content": content,
      if (imageUrl != null) "imageUrl": imageUrl,
      if (date != null) "date": date,
    });
  }

  /// Delete News
  Future<void> deleteNews(String id) async {
    await _db.collection(_collection).doc(id).delete();
  }

  /// Get News by ID
  Future<Map<String, dynamic>?> getNewsById(String id) async {
    final doc = await _db.collection(_collection).doc(id).get();
    if (doc.exists) {
      final data = doc.data()!;
      data['id'] = doc.id;
      return data;
    }
    return null;
  }
}
