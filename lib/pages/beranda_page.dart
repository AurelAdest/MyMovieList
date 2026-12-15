import 'package:flutter/material.dart';

import 'film_detail_page.dart';
import '../models/film.dart';
import '../utils/statistik.dart';
import '../widgets/kartu_film.dart';

class BerandaPage extends StatelessWidget {
  final List<Film> daftarFilm;

  const BerandaPage({super.key, required this.daftarFilm});

  List<Film> _filmTerbaru() {
    final urut = List<Film>.from(daftarFilm);
    urut.sort((a, b) => b.tglTonton.compareTo(a.tglTonton));
    return urut.take(3).toList();
  }

  @override
  Widget build(BuildContext context) {
    final terbaru = _filmTerbaru();

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  height: 240,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0xFF3A66B7), Color(0xFF3A66B7)],
                    ),
                    borderRadius: const BorderRadius.vertical(
                      bottom: Radius.circular(28),
                    ),
                  ),
                  child: const SafeArea(
                    child: Padding(
                      padding: EdgeInsets.fromLTRB(20, 16, 20, 0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'MyMovieList',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 16,
                              letterSpacing: 1.2,
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(
                            'Halo, Movie Lover!',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 26,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'Catat film yang sudah dan mau kamu tonton.',
                            style: TextStyle(color: Colors.white70),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Positioned(
                  left: 16,
                  right: 16,
                  bottom: -50,
                  child: _kartuStatistik(),
                ),
              ],
            ),
            const SizedBox(height: 70),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                'Film Terbaru',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 190,
              child: terbaru.isEmpty
                  ? const Center(child: Text('Belum ada film.'))
                  : ListView.separated(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: terbaru.length,
                      separatorBuilder: (context, index) =>
                          const SizedBox(width: 12),
                      itemBuilder: (context, index) {
                        final film = terbaru[index];
                        return KartuFilmMini(
                          film: film,
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => FilmDetailPage(film: film),
                              ),
                            );
                          },
                        );
                      },
                    ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _kartuStatistik() {
    return Card(
      elevation: 6,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
        child: Row(
          children: [
            Expanded(
              child: _Metrik(
                ikon: Icons.movie,
                nilai: '${daftarFilm.length}',
                label: 'Total Film',
              ),
            ),
            Expanded(
              child: _Metrik(
                ikon: Icons.star,
                nilai: hitungRataRating(daftarFilm).toStringAsFixed(2),
                label: 'Rata Rating',
              ),
            ),
            Expanded(
              child: _Metrik(
                ikon: Icons.category,
                nilai: genreTerbanyak(daftarFilm),
                label: 'Genre Top',
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Metrik extends StatelessWidget {
  final IconData ikon;
  final String nilai;
  final String label;

  const _Metrik({required this.ikon, required this.nilai, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(ikon, color: const Color.fromARGB(255, 58, 102, 183)),
        const SizedBox(height: 4),
        Text(
          nilai,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        Text(
          label,
          style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
        ),
      ],
    );
  }
}
