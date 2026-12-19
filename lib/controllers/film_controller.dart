// Controller GetX: sumber data film (CRUD, filter genre, profil).
import 'package:get/get.dart';

import '../models/film.dart';

class FilmController extends GetxController {
  final daftarFilm = <Film>[].obs;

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

  Future<void> tambahFilm(Film film) async {
    await _denganLoading(() => daftarFilm.add(film));
  }

  Future<void> updateFilm(Film film) async {
    await _denganLoading(() {
      final indeks = daftarFilm.indexWhere((f) => f.id == film.id);
      if (indeks >= 0) {
        daftarFilm[indeks] = film;
      }
    });
  }

  Future<void> _denganLoading(void Function() aksi) async {
    isLoading.value = true;
    try {
      await Future.delayed(const Duration(milliseconds: 600));
      aksi();
    } finally {
      isLoading.value = false;
    }
  }

  void hapusFilm(String id) {
    daftarFilm.removeWhere((film) => film.id == id);
  }

  void setPosterPath(String id, String path) {
    final indeks = daftarFilm.indexWhere((f) => f.id == id);

    if (indeks >= 0) {
      daftarFilm[indeks] = daftarFilm[indeks].copyWith(posterPath: path);
    }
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
