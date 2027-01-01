import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/shared_film_note.dart';

class SharedFilmNotesController {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final CollectionReference<Map<String, dynamic>> _collection =
      FirebaseFirestore.instance.collection('diskusi_film_komunitas');

  Stream<List<SharedFilmNote>> streamCatatan() {
    return _collection
        .orderBy('dibuatPada', descending: true)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs.map(SharedFilmNote.fromDocument).toList(),
        );
  }

  Future<void> tambahCatatan({
    required String judulDiskusi,
    required String topik,
    required String isi,
    required String namaAlias,
  }) async {
    final userId = _auth.currentUser?.uid;
    if (userId == null) {
      throw StateError('Sesi Firebase belum aktif. Silakan coba lagi.');
    }

    await _collection.add({
      'judulDiskusi': judulDiskusi,
      'topik': topik,
      'isi': isi,
      'namaAlias': namaAlias,
      'pemilikId': userId,
      'dibuatPada': FieldValue.serverTimestamp(),
    });
  }

  Future<void> updateCatatan({
    required String id,
    required String judulDiskusi,
    required String topik,
    required String isi,
    required String namaAlias,
  }) async {
    final userId = _auth.currentUser?.uid;
    if (userId == null) {
      throw StateError('Sesi Firebase belum aktif. Silakan coba lagi.');
    }

    await _collection.doc(id).update({
      'judulDiskusi': judulDiskusi,
      'topik': topik,
      'isi': isi,
      'namaAlias': namaAlias,
      'pemilikId': userId,
    });
  }

  Future<void> hapusCatatan(String id) async {
    if (_auth.currentUser == null) {
      throw StateError('Sesi Firebase belum aktif. Silakan coba lagi.');
    }
    await _collection.doc(id).delete();
  }
}
