import 'package:flutter/material.dart';

import '../models/film.dart';
import '../utils/format_tanggal.dart';
import '../widgets/chip_filter.dart';
import '../widgets/kartu_film.dart';

class FilmDetailPage extends StatelessWidget {
  final Film film;

  const FilmDetailPage({super.key, required this.film});

  Widget _bintang(double rating) {
    final nilai = rating / 2;
    return Row(
      children: [
        for (int i = 0; i < 5; i++)
          Icon(
            nilai >= i + 1
                ? Icons.star
                : (nilai >= i + 0.5 ? Icons.star_half : Icons.star_border),
            color: Colors.amber,
            size: 28,
          ),
        const SizedBox(width: 8),
        Text(
          '${rating.toStringAsFixed(1)}/10',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Film')),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PosterFilm(film: film, width: double.infinity, height: 280),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    film.judul,
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF26364D),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Chip(
                    label: Text(
                      film.genre,
                      style: const TextStyle(color: Colors.white),
                    ),
                    backgroundColor: warnaGenre(film.genre),
                    side: BorderSide.none,
                  ),
                  const SizedBox(height: 8),
                  _bintang(film.rating),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      const Icon(
                        Icons.calendar_today,
                        size: 18,
                        color: Color(0xFF3A66B7),
                      ),
                      const SizedBox(width: 8),
                      Text(formatTanggal(film.tglTonton)),
                    ],
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Catatan',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF26364D),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              film.catatan.isEmpty
                                  ? 'Tidak ada catatan.'
                                  : film.catatan,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
