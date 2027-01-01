import 'package:cloud_firestore/cloud_firestore.dart';

class SharedFilmNote {
  final String id;
  final String judulDiskusi;
  final String topik;
  final String isi;
  final String namaAlias;
  final String pemilikId;
  final DateTime dibuatPada;

  const SharedFilmNote({
    required this.id,
    required this.judulDiskusi,
    required this.topik,
    required this.isi,
    required this.namaAlias,
    required this.pemilikId,
    required this.dibuatPada,
  });

  factory SharedFilmNote.fromDocument(
    QueryDocumentSnapshot<Map<String, dynamic>> document,
  ) {
    final data = document.data();
    final createdAt = data['dibuatPada'];

    return SharedFilmNote(
      id: document.id,
      judulDiskusi: data['judulDiskusi'] as String,
      topik: data['topik'] as String,
      isi: data['isi'] as String,
      namaAlias: data['namaAlias'] as String,
      pemilikId: data['pemilikId'] as String,
      dibuatPada: createdAt is Timestamp ? createdAt.toDate() : DateTime.now(),
    );
  }

  Map<String, Object> toFirestore() => {
    'judulDiskusi': judulDiskusi,
    'topik': topik,
    'isi': isi,
    'namaAlias': namaAlias,
    'dibuatPada': Timestamp.fromDate(dibuatPada),
  };
}
