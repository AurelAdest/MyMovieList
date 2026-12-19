// Halaman Detail film: poster, genre, rating bintang, tanggal, catatan.
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'kamera_page.dart';
import '../controllers/film_controller.dart';
import '../models/film.dart';
import '../utils/format_tanggal.dart';
import '../widgets/chip_filter.dart';
import '../widgets/kartu_film.dart';

const Color warnaPrimary = Color(0xFF3A66B7);
const Color warnaNavy = Color(0xFF24477F);
const Color warnaBackground = Color(0xFFEAF0FA);
const Color warnaCard = Color(0xFFFFFFFF);
const Color warnaText = Color(0xFF26364D);

class FilmDetailPage extends StatelessWidget {
  final Film film;
  final String? heroTag;

  const FilmDetailPage({super.key, required this.film, this.heroTag});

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
          style: const TextStyle(fontWeight: FontWeight.bold, color: warnaText),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final c = Get.find<FilmController>();

    return Obx(() {
      final filmTerbaru = c.daftarFilm.firstWhere(
        (item) => item.id == film.id,
        orElse: () => film,
      );

      return Scaffold(
        backgroundColor: warnaBackground,
        appBar: AppBar(
          title: const Text('Detail Film'),
          backgroundColor: warnaNavy,
          foregroundColor: Colors.white,
        ),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              PosterFilm(
                film: filmTerbaru,
                width: double.infinity,
                height: 280,
                heroTag: heroTag,
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      filmTerbaru.judul,
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: warnaText,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Chip(
                      label: Text(
                        filmTerbaru.genre,
                        style: const TextStyle(color: Colors.white),
                      ),
                      backgroundColor: warnaGenre(filmTerbaru.genre),
                      side: BorderSide.none,
                    ),
                    const SizedBox(height: 8),
                    _bintang(filmTerbaru.rating),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        const Icon(
                          Icons.calendar_today,
                          size: 18,
                          color: warnaPrimary,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          formatTanggal(filmTerbaru.tglTonton),
                          style: const TextStyle(color: warnaText),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: Card(
                        color: warnaCard,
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
                                  color: warnaText,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                filmTerbaru.catatan.isEmpty
                                    ? 'Tidak ada catatan.'
                                    : filmTerbaru.catatan,
                                style: const TextStyle(color: warnaText),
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
        floatingActionButton: FloatingActionButton(
          tooltip: 'Ambil foto poster',
          backgroundColor: warnaPrimary,
          foregroundColor: Colors.white,
          onPressed: () => Get.to(() => KameraFilmPage(filmId: filmTerbaru.id)),
          child: const Icon(Icons.camera_alt),
        ),
      );
    });
  }
}
