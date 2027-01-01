// Tab Beranda: header gradient, kartu statistik, 3 film terbaru.
import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';

import '../controllers/film_controller.dart';
import '../theme/app_colors.dart';
import '../utils/statistik.dart';
import '../widgets/kartu_film.dart';
import 'film_detail_page.dart';

class BerandaPage extends StatelessWidget {
  const BerandaPage({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<FilmController>();

    return Scaffold(
      backgroundColor: AppColors.background,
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
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [AppColors.primary, AppColors.primaryDark],
                    ),
                    borderRadius: BorderRadius.vertical(
                      bottom: Radius.circular(28),
                    ),
                  ),
                  child: SafeArea(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'MyMovieList',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 16,
                              letterSpacing: 1.2,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Obx(
                            () => Text(
                              'Halo, ${c.namaPengguna.value}!',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 26,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          const SizedBox(height: 4),
                          const Text(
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
                  child: _kartuStatistik(c),
                ),
              ],
            ),

            const SizedBox(height: 70),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                'Film Terbaru',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppColors.text,
                ),
              ),
            ),

            const SizedBox(height: 12),

            SizedBox(
              height: 190,
              child: Obx(() {
                final terbaru = c.filmTerbaru;

                if (terbaru.isEmpty) {
                  return const Center(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 24),
                      child: Text(
                        'Belum ada film. Tambahkan lewat tab Daftar Film.',
                        textAlign: TextAlign.center,
                      ),
                    ),
                  );
                }

                return ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: terbaru.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 12),
                  itemBuilder: (context, index) {
                    final film = terbaru[index];
                    final tag = 'poster-mini-${film.id}';

                    return KartuFilmMini(
                      film: film,
                      heroTag: tag,
                      onTap: () {
                        Get.to(() => FilmDetailPage(film: film, heroTag: tag));
                      },
                    );
                  },
                );
              }),
            ),

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _kartuStatistik(FilmController c) {
    return Obx(() {
      final data = c.daftarFilm.toList();

      return Card(
        color: AppColors.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 6,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
          child: Row(
            children: [
              Expanded(
                child: _Metrik(
                  ikon: Icons.movie,
                  nilai: '${data.length}',
                  label: 'Total Film',
                ),
              ),
              Expanded(
                child: _Metrik(
                  ikon: Icons.star,
                  nilai: hitungRataRating(data).toStringAsFixed(2),
                  label: 'Rata Rating',
                ),
              ),
              Expanded(
                child: _Metrik(
                  ikon: Icons.category,
                  nilai: genreTerbanyak(data),
                  label: 'Genre Top',
                ),
              ),
            ],
          ),
        ),
      );
    });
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
        Icon(ikon, color: AppColors.primary),
        const SizedBox(height: 4),
        Text(
          nilai,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: AppColors.text,
          ),
        ),
        Text(
          label,
          style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
        ),
      ],
    );
  }
}
