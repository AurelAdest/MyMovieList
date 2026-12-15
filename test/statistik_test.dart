import 'package:flutter_test/flutter_test.dart';

import 'package:mymovielist/models/film.dart';
import 'package:mymovielist/utils/statistik.dart';

Film buatFilm(String id, String genre, double rating) {
  return Film(
    id: id,
    judul: 'Film $id',
    genre: genre,
    rating: rating,
    tglTonton: DateTime(2026, 1, 1),
    catatan: '',
  );
}

void main() {
  group('hitungRataRating', () {
    test('list kosong mengembalikan 0.0', () {
      expect(hitungRataRating([]), 0.0);
    });

    test('satu film mengembalikan rating film itu', () {
      expect(hitungRataRating([buatFilm('1', 'Action', 7.5)]), 7.5);
    });

    test('rata-rata dibulatkan 2 desimal', () {
      final daftar = [
        buatFilm('1', 'Action', 8.0),
        buatFilm('2', 'Drama', 7.5),
        buatFilm('3', 'Comedy', 9.0),
      ];

      expect(hitungRataRating(daftar), 8.17);
    });
  });

  group('genreTerbanyak', () {
    test('list kosong mengembalikan "Belum ada"', () {
      expect(genreTerbanyak([]), 'Belum ada');
    });

    test('mengembalikan genre dengan jumlah terbanyak', () {
      final daftar = [
        buatFilm('1', 'Action', 8.0),
        buatFilm('2', 'Drama', 7.0),
        buatFilm('3', 'Drama', 9.0),
        buatFilm('4', 'Horror', 6.0),
        buatFilm('5', 'Drama', 5.5),
      ];
      expect(genreTerbanyak(daftar), 'Drama');
    });

    test('jika seri, genre yang pertama muncul dipilih', () {
      final daftar = [
        buatFilm('1', 'Comedy', 8.0),
        buatFilm('2', 'Sci-Fi', 7.0),
      ];
      expect(genreTerbanyak(daftar), 'Comedy');
    });
  });

  group('filterFavorit', () {
    final daftar = [
      buatFilm('1', 'Action', 6.0),
      buatFilm('2', 'Drama', 9.0),
      buatFilm('3', 'Comedy', 7.5),
      buatFilm('4', 'Horror', 4.0),
    ];

    test('hanya mengembalikan film dengan rating >= minRating', () {
      final hasil = filterFavorit(daftar, 7.5);
      expect(hasil.length, 2);
      expect(hasil.every((f) => f.rating >= 7.5), true);
    });

    test('hasil diurutkan rating menurun (descending)', () {
      final hasil = filterFavorit(daftar, 0.0);
      expect(hasil.map((f) => f.rating).toList(), [9.0, 7.5, 6.0, 4.0]);
    });

    test('tidak ada yang memenuhi mengembalikan list kosong', () {
      expect(filterFavorit(daftar, 9.5), isEmpty);
    });

    test('list asli tidak berubah urutannya', () {
      filterFavorit(daftar, 0.0);
      expect(daftar.first.id, '1');
    });
  });
}
