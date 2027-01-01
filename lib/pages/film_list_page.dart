// Tab Daftar Film: pencarian, chip filter genre, chip urutan, daftar film, dan FAB.
// Interaksi item: tap = detail, long press = edit, double tap = hapus.

import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';

import '../controllers/film_controller.dart';
import '../models/film.dart';
import '../widgets/chip_filter.dart';
import '../widgets/empty_state.dart';
import '../widgets/form_film_dialog.dart';
import '../widgets/kartu_film.dart';
import '../theme/app_colors.dart';
import 'film_detail_page.dart';

class FilmListPage extends StatelessWidget {
  const FilmListPage({super.key});

  static const Color warnaUtama = AppColors.primary;
  static const Color warnaTeks = AppColors.text;

  @override
  Widget build(BuildContext context) {
    final c = Get.find<FilmController>();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Daftar Film'),
        backgroundColor: warnaUtama,
        foregroundColor: Colors.white,
      ),
      body: Stack(
        children: [
          Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 12, 12, 0),
                child: TextField(
                  onChanged: c.setKataCari,
                  decoration: InputDecoration(
                    hintText: 'Cari judul film...',
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: const EdgeInsets.symmetric(vertical: 0),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),

              SizedBox(
                height: 56,
                child: Obx(
                  () => ListView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    children: [
                      _chip(
                        ChipFilter(
                          label: 'Semua',
                          aktif: c.filterGenre.value.isEmpty,
                          warna: warnaUtama,
                          onTap: () => c.gantiFilter(''),
                        ),
                      ),
                      for (final genre in daftarGenre)
                        _chip(
                          ChipFilter(
                            label: genre,
                            aktif: c.filterGenre.value == genre,
                            warna: warnaGenre(genre),
                            onTap: () => c.gantiFilter(genre),
                          ),
                        ),
                    ],
                  ),
                ),
              ),

              SizedBox(
                height: 48,
                child: Obx(
                  () => ListView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 4,
                    ),
                    children: [
                      const Center(
                        child: Padding(
                          padding: EdgeInsets.only(right: 8),
                          child: Text(
                            'Urutkan:',
                            style: TextStyle(color: warnaTeks),
                          ),
                        ),
                      ),
                      _chipUrut(c, 'rating', 'Rating'),
                      _chipUrut(c, 'tanggal', 'Tanggal'),
                      _chipUrut(c, 'judul', 'Judul'),
                    ],
                  ),
                ),
              ),

              Expanded(
                child: Obx(() {
                  final daftar = c.filmTerfilter;

                  if (daftar.isEmpty) {
                    final adaFilm = c.daftarFilm.isNotEmpty;
                    return EmptyState(
                      ikon: adaFilm ? Icons.search_off : Icons.movie_filter,
                      judul: adaFilm
                          ? 'Film tidak ditemukan'
                          : 'Belum ada film',
                      pesan: adaFilm
                          ? 'Coba ubah kata pencarian atau filter genre.'
                          : 'Tekan tombol + untuk menambah film pertamamu.',
                    );
                  }

                  return ListView.builder(
                    padding: const EdgeInsets.only(bottom: 88),
                    itemCount: daftar.length,
                    itemBuilder: (context, index) {
                      final film = daftar[index];
                      final tag = 'poster-list-${film.id}';

                      return KartuFilm(
                        film: film,
                        heroTag: tag,
                        onTap: () {
                          Get.to(
                            () => FilmDetailPage(film: film, heroTag: tag),
                          );
                        },
                        onEdit: () => _editFilm(context, c, film),
                        onDelete: () => _konfirmasiHapus(c, film),
                        onLongPress: () {
                          _editFilm(context, c, film);
                        },
                        onDoubleTap: () {
                          _konfirmasiHapus(c, film);
                        },
                      );
                    },
                  );
                }),
              ),
            ],
          ),

          Positioned.fill(
            child: Obx(
              () => c.isLoading.value
                  ? Container(
                      color: Colors.black26,
                      child: const Center(
                        child: CircularProgressIndicator(
                          color: AppColors.primary,
                        ),
                      ),
                    )
                  : const SizedBox.shrink(),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: warnaUtama,
        foregroundColor: Colors.white,
        onPressed: () => _tanyaTambah(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _chip(Widget chip) {
    return Padding(padding: const EdgeInsets.only(right: 8), child: chip);
  }

  Widget _chipUrut(FilmController c, String kunci, String nama) {
    final aktif = c.urutKunci.value == kunci;
    final panah = c.urutNaik.value ? '↑' : '↓';

    return _chip(
      ChipFilter(
        label: aktif ? '$nama $panah' : nama,
        aktif: aktif,
        warna: warnaUtama,
        onTap: () => c.gantiUrut(kunci),
      ),
    );
  }

  void _tanyaTambah(BuildContext context) {
    final messenger = ScaffoldMessenger.of(context);
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: const Text('Mau tambah film?'),
          backgroundColor: warnaUtama,
          behavior: SnackBarBehavior.floating,
          action: SnackBarAction(
            label: 'TAMBAH',
            textColor: Colors.white,
            onPressed: _bukaDialogTambah,
          ),
        ),
      );
  }

  void _bukaDialogTambah() {
    final c = Get.find<FilmController>();

    Get.dialog(
      Dialog(
        backgroundColor: AppColors.surface,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Tambah Film',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: warnaUtama,
                ),
              ),
              const SizedBox(height: 16),
              FormFilm(
                labelSubmit: 'SIMPAN',
                onBatal: () => Get.back(),
                onSubmit: (film) async {
                  Get.back();
                  await c.tambahFilm(film);

                  Get.snackbar(
                    'Film ditambahkan',
                    'Film "${film.judul}" berhasil ditambahkan',
                    backgroundColor: warnaUtama,
                    colorText: Colors.white,
                    snackPosition: SnackPosition.BOTTOM,
                    margin: const EdgeInsets.all(12),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _editFilm(
    BuildContext context,
    FilmController c,
    Film film,
  ) async {
    final hasil = await showModalBottomSheet<Film>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: AppColors.surface,
      builder: (context) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Edit Film',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: warnaUtama,
                ),
              ),
              const SizedBox(height: 16),
              FormFilm(
                filmAwal: film,
                labelSubmit: 'PERBARUI',
                onBatal: () => Navigator.pop(context),
                onSubmit: (updatedFilm) => Navigator.pop(context, updatedFilm),
              ),
            ],
          ),
        ),
      ),
    );

    if (hasil != null) {
      try {
        await c.updateFilm(hasil);

        Get.snackbar(
          'Film diperbarui',
          'Film "${hasil.judul}" berhasil diperbarui',
          backgroundColor: warnaUtama,
          colorText: Colors.white,
          snackPosition: SnackPosition.BOTTOM,
          margin: const EdgeInsets.all(12),
        );
      } catch (error) {
        Get.snackbar('Gagal memperbarui film', error.toString());
      }
    }
  }

  void _konfirmasiHapus(FilmController c, Film film) {
    Get.dialog(
      AlertDialog(
        backgroundColor: AppColors.surface,
        title: const Text('Konfirmasi', style: TextStyle(color: warnaTeks)),
        content: Text(
          'Hapus film ${film.judul}?',
          style: const TextStyle(color: warnaTeks),
        ),
        actions: [
          TextButton(
            style: TextButton.styleFrom(foregroundColor: warnaUtama),
            onPressed: () => Get.back(),
            child: const Text('BATAL', style: TextStyle(color: warnaUtama)),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: warnaUtama,
              foregroundColor: Colors.white,
            ),
            onPressed: () async {
              try {
                await c.hapusFilm(film.id);
                Get.back();
                Get.snackbar(
                  'Film dihapus',
                  '"${film.judul}" berhasil dihapus',
                  backgroundColor: Colors.red,
                  colorText: Colors.white,
                  snackPosition: SnackPosition.BOTTOM,
                  margin: const EdgeInsets.all(12),
                );
              } catch (error) {
                Get.back();
                Get.snackbar('Gagal menghapus film', error.toString());
              }
            },
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}
