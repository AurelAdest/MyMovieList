// Controller GetX: sumber data film (CRUD, filter genre, profil).
import 'package:get/get.dart';

import '../models/film.dart';

class FilmController extends GetxController {
  final daftarFilm = <Film>[].obs;

  final filterGenre = ''.obs;
  final namaPengguna = 'Movie Lover'.obs;

  @override
  void onInit() {
    super.onInit();

    daftarFilm.addAll([
      Film(
        id: '1',
        judul: 'Interstellar',
        genre: 'Sci-Fi',
        rating: 9.0,
        tglTonton: DateTime(2026, 11, 20),
        catatan: 'Visualnya luar biasa.',
      ),
      Film(
        id: '2',
        judul: 'The Conjuring',
        genre: 'Horror',
        rating: 7.5,
        tglTonton: DateTime(2026, 11, 28),
        catatan: 'Seram tapi seru.',
      ),
      Film(
        id: '3',
        judul: 'Mad Max: Fury Road',
        genre: 'Action',
        rating: 8.5,
        tglTonton: DateTime(2026, 12, 2),
        catatan: 'Aksinya nonstop.',
      ),
      Film(
        id: '4',
        judul: 'Parasite',
        genre: 'Drama',
        rating: 9.5,
        tglTonton: DateTime(2026, 12, 8),
        catatan: 'Ceritanya sangat kuat.',
      ),
      Film(
        id: '5',
        judul: 'Superbad',
        genre: 'Comedy',
        rating: 7.0,
        tglTonton: DateTime(2026, 12, 12),
        catatan: 'Lucu, cocok buat santai.',
      ),
    ]);
  }

  List<Film> get filmTerfilter {
    final semua = daftarFilm.toList();
    final genre = filterGenre.value;

    if (genre.isEmpty) return semua;

    return semua.where((film) => film.genre == genre).toList();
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

  void tambahFilm(Film film) {
    daftarFilm.add(film);
  }

  void updateFilm(Film film) {
    final indeks = daftarFilm.indexWhere((f) => f.id == film.id);

    if (indeks >= 0) {
      daftarFilm[indeks] = film;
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
}
