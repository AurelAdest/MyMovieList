// Controller GetX: sumber data film (CRUD, filter genre, profil).
import 'dart:convert';

import 'package:cross_file/cross_file.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:sqflite/sqflite.dart';

import '../helpers/db_helper.dart';
import '../models/film.dart';
import '../models/film_location.dart';

class FilmController extends GetxController {
  final daftarFilm = <Film>[].obs;
  final daftarLokasi = <FilmLocation>[].obs;

  final filterGenre = ''.obs;
  final namaPengguna = 'Movie Lover'.obs;

  final kataCari = ''.obs;
  final urutKunci = ''.obs;
  final urutNaik = false.obs;
  final isLoading = false.obs;

  List<Film> get filmTerfilter {
    var hasil = daftarFilm.toList();

    final genre = filterGenre.value;
    if (genre.isNotEmpty) {
      hasil = hasil.where((f) => f.genre == genre).toList();
    }

    final kata = kataCari.value.trim().toLowerCase();
    if (kata.isNotEmpty) {
      hasil = hasil.where((f) => f.judul.toLowerCase().contains(kata)).toList();
    }

    final kunci = urutKunci.value;
    final naik = urutNaik.value;

    if (kunci.isNotEmpty) {
      hasil.sort((a, b) {
        final banding = switch (kunci) {
          'rating' => a.rating.compareTo(b.rating),
          'tanggal' => a.tglTonton.compareTo(b.tglTonton),
          _ => a.judul.toLowerCase().compareTo(b.judul.toLowerCase()),
        };

        return naik ? banding : -banding;
      });
    }

    return hasil;
  }

  List<Film> get filmTerbaru {
    final urut = daftarFilm.toList();

    urut.sort((a, b) {
      final banding = b.tglTonton.compareTo(a.tglTonton);
      return banding != 0 ? banding : b.id.compareTo(a.id);
    });

    return urut.take(3).toList();
  }

  Film? cariFilm(String id) {
    final indeks = daftarFilm.indexWhere((film) => film.id == id);

    if (indeks < 0) return null;
    return daftarFilm[indeks];
  }

  // Membaca data film dari SQLite saat controller dibuat.
  @override
  void onInit() {
    super.onInit();
    muat();
    muatLokasi().catchError((error) {
      debugPrint('Gagal membaca lokasi film: $error');
    });
  }

  Future<void> muat() async {
    try {
      final data = await DbHelper.readItem();
      daftarFilm.assignAll(data.map(Film.fromMap));
    } catch (e) {
      debugPrint('Gagal membaca database: $e');
    }
  }

  Future<void> muatLokasi() async {
    final data = await DbHelper.readLokasi();
    daftarLokasi.assignAll(data.map(FilmLocation.fromMap));
  }

  // Menambahkan film ke SQLite.
  Future<void> tambahFilm(Film film) async {
    await _denganLoading(() async {
      await DbHelper.addItem(film.toMap());
      await muat();
    });
  }

  // Memperbarui film berdasarkan ID.
  Future<void> updateFilm(Film film) async {
    await _denganLoading(() async {
      await DbHelper.updateItem(film.id, film.toMap());

      await muat();
    });
  }

  Future<void> _denganLoading(Future<void> Function() aksi) async {
    isLoading.value = true;

    try {
      await aksi();
    } finally {
      isLoading.value = false;
    }
  }

  // Menghapus film dari SQLite.
  Future<void> hapusFilm(String id) async {
    await DbHelper.deleteItem(id);
    await muat();
    await muatLokasi();
  }

  Future<void> tambahLokasi({
    required String filmId,
    required String address,
    required double latitude,
    required double longitude,
  }) async {
    await DbHelper.addLokasi({
      'filmId': filmId,
      'address': address,
      'latitude': latitude,
      'longitude': longitude,
    });
    await muatLokasi();
  }

  Future<void> hapusLokasi(int id) async {
    await DbHelper.deleteLokasi(id);
    await muatLokasi();
  }

  // Menyimpan poster: Base64 untuk Web dan file lokal untuk Android.
  Future<void> setPosterPath(String id, XFile foto) async {
    final film = cariFilm(id);
    if (film == null) return;

    String posterPath;

    if (kIsWeb) {
      final bytes = await foto.readAsBytes();
      posterPath = 'data:image/jpeg;base64,${base64Encode(bytes)}';
    } else {
      final tujuan =
          '${await getDatabasesPath()}/poster_${DateTime.now().millisecondsSinceEpoch}.jpg';

      await foto.saveTo(tujuan);
      posterPath = tujuan;
    }

    await DbHelper.updateItem(
      id,
      film.copyWith(posterPath: posterPath).toMap(),
    );

    await muat();
  }

  void gantiFilter(String genre) {
    filterGenre.value = filterGenre.value == genre ? '' : genre;
  }

  void simpanProfil(String nama) {
    namaPengguna.value = nama;
  }

  void setKataCari(String kata) {
    kataCari.value = kata;
  }

  void gantiUrut(String kunci) {
    if (urutKunci.value != kunci) {
      urutKunci.value = kunci;
      urutNaik.value = false;
    } else if (!urutNaik.value) {
      urutNaik.value = true;
    } else {
      urutKunci.value = '';
      urutNaik.value = false;
    }
  }
}
