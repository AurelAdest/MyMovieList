// Fungsi statistik: rata-rata rating, genre terbanyak, filter favorit.
import '../models/film.dart';

double hitungRataRating(List<Film> daftar) {
  if (daftar.isEmpty) return 0.0;

  double total = 0.0;
  for (final film in daftar) {
    total += film.rating;
  }

  final rata = total / daftar.length;

  return (rata * 100).round() / 100;
}

String genreTerbanyak(List<Film> daftar) {
  if (daftar.isEmpty) return 'Belum ada';

  final Map<String, int> hitung = {};
  for (final film in daftar) {
    hitung[film.genre] = (hitung[film.genre] ?? 0) + 1;
  }

  String genreTop = '';
  int jumlahTop = 0;
  hitung.forEach((genre, jumlah) {
    if (jumlah > jumlahTop) {
      genreTop = genre;
      jumlahTop = jumlah;
    }
  });

  return genreTop;
}

List<Film> filterFavorit(List<Film> daftar, double minRating) {
  final hasil = daftar.where((film) => film.rating >= minRating).toList();
  hasil.sort((a, b) => b.rating.compareTo(a.rating));
  return hasil;
}
