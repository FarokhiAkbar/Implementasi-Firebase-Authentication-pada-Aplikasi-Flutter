// lib/services/profile_service.dart
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user_model.dart';

class ProfileService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String collection = 'profiles';

  // CREATE - Membuat profil user baru
  Future<void> createProfile(UserModel user) async {
    try {
      await _firestore.collection(collection).doc(user.uid).set(user.toMap());
    } catch (e) {
      throw 'Gagal membuat profil: $e';
    }
  }

  // READ - Mendapatkan profil user berdasarkan UID
  Future<UserModel?> getProfile(String uid) async {
    try {
      DocumentSnapshot doc = await _firestore.collection(collection).doc(uid).get();
      
      if (doc.exists && doc.data() != null) {
        return UserModel.fromMap(doc.data() as Map<String, dynamic>, uid);
      }
      return null;
    } catch (e) {
      throw 'Gagal mengambil profil: $e';
    }
  }

  // READ - Mendapatkan profil dengan stream (real-time)
  Stream<UserModel?> getProfileStream(String uid) {
    return _firestore.collection(collection).doc(uid).snapshots().map((doc) {
      if (doc.exists && doc.data() != null) {
        return UserModel.fromMap(doc.data()!, uid);
      }
      return null;
    });
  }

  // UPDATE - Mengupdate profil user
  Future<void> updateProfile(String uid, Map<String, dynamic> data) async {
    try {
      await _firestore.collection(collection).doc(uid).update(data);
    } catch (e) {
      throw 'Gagal mengupdate profil: $e';
    }
  }

  // DELETE - Menghapus profil user
  Future<void> deleteProfile(String uid) async {
    try {
      await _firestore.collection(collection).doc(uid).delete();
    } catch (e) {
      throw 'Gagal menghapus profil: $e';
    }
  }

  // READ ALL - Mendapatkan semua profil (untuk list data)
  Future<List<UserModel>> getAllProfilesFuture() async {
    try {
      QuerySnapshot snapshot = await _firestore.collection(collection).get();
      
      return snapshot.docs.map((doc) {
        return UserModel.fromMap(doc.data() as Map<String, dynamic>, doc.id);
      }).toList();
    } catch (e) {
      throw 'Gagal mengambil daftar profil: $e';
    }
  }

  // READ ALL - Mendapatkan semua profil dengan stream (real-time)
  Stream<List<UserModel>> getAllProfiles() {
    return _firestore.collection(collection).snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        return UserModel.fromMap(doc.data(), doc.id);
      }).toList();
    });
  }

  // READ ALL - Mendapatkan profil dengan pagination
  Future<List<UserModel>> getProfilesPaginated({
    int limit = 10,
    DocumentSnapshot? lastDocument,
  }) async {
    try {
      Query query = _firestore.collection(collection).limit(limit);
      
      if (lastDocument != null) {
        query = query.startAfterDocument(lastDocument);
      }
      
      QuerySnapshot snapshot = await query.get();
      
      return snapshot.docs.map((doc) {
        return UserModel.fromMap(doc.data() as Map<String, dynamic>, doc.id);
      }).toList();
    } catch (e) {
      throw 'Gagal mengambil profil: $e';
    }
  }

  // CHECK - Cek apakah profil sudah ada
  Future<bool> profileExists(String uid) async {
    try {
      DocumentSnapshot doc = await _firestore.collection(collection).doc(uid).get();
      return doc.exists;
    } catch (e) {
      throw 'Gagal mengecek profil: $e';
    }
  }

  // SEARCH - Cari profil berdasarkan nama
  Future<List<UserModel>> searchProfilesByName(String name) async {
    try {
      QuerySnapshot snapshot = await _firestore
          .collection(collection)
          .where('displayName', isGreaterThanOrEqualTo: name)
          .where('displayName', isLessThanOrEqualTo: '$name\uf8ff')
          .get();
      
      return snapshot.docs.map((doc) {
        return UserModel.fromMap(doc.data() as Map<String, dynamic>, doc.id);
      }).toList();
    } catch (e) {
      throw 'Gagal mencari profil: $e';
    }
  }

  // UPDATE SPECIFIC FIELD - Update field tertentu saja
  Future<void> updateDisplayName(String uid, String displayName) async {
    try {
      await _firestore.collection(collection).doc(uid).update({
        'displayName': displayName,
      });
    } catch (e) {
      throw 'Gagal mengupdate nama: $e';
    }
  }

  Future<void> updateBio(String uid, String bio) async {
    try {
      await _firestore.collection(collection).doc(uid).update({
        'bio': bio,
      });
    } catch (e) {
      throw 'Gagal mengupdate bio: $e';
    }
  }

  Future<void> updatePhotoUrl(String uid, String photoUrl) async {
    try {
      await _firestore.collection(collection).doc(uid).update({
        'photoUrl': photoUrl,
      });
    } catch (e) {
      throw 'Gagal mengupdate foto: $e';
    }
  }
}