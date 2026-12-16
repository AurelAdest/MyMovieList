// Tab Daftar Film: chip filter, daftar film, FAB tambah, edit, hapus.
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/film_controller.dart';
import '../models/film.dart';
import '../widgets/chip_filter.dart';
import '../widgets/form_film_dialog.dart';
import '../widgets/kartu_film.dart';
import 'film_detail_page.dart';
import 'film_edit_page.dart';

class FilmListPage extends StatelessWidget {
  const FilmListPage({super.key});

  static const Color warnaUtama = Color(0xFF3A66B7);
  static const Color warnaTeks = Color(0xFF26364D);

  @override
  Widget build(BuildContext context) {
    final c = Get.find<FilmController>();

    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Film')),

      body: Column(
        children: [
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

          Expanded(
            child: Obx(() {
              final daftar = c.filmTerfilter;

              if (daftar.isEmpty) {
                return const Center(
                  child: Padding(
                    padding: EdgeInsets.all(24),
                    child: Text(
                      'Belum ada film.\nTekan tombol + untuk menambah.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: warnaTeks),
                    ),
                  ),
                );
              }

              return ListView.builder(
                padding: const EdgeInsets.only(bottom: 88),
                itemCount: daftar.length,
                itemBuilder: (context, index) {
                  final film = daftar[index];

                  return KartuFilm(
                    film: film,

                    onTap: () {
                      Get.to(() => FilmDetailPage(film: film));
                    },

                    onLongPress: () {
                      _editFilm(c, film);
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
        backgroundColor: Colors.white,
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
                onSubmit: (film) {
                  c.tambahFilm(film);
                  Get.back();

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

  Future<void> _editFilm(FilmController c, Film film) async {
    final hasil = await Get.to<Film>(() => FilmEditPage(film: film));

    if (hasil != null) {
      c.updateFilm(hasil);

      Get.snackbar(
        'Film diperbarui',
        'Film "${hasil.judul}" berhasil diperbarui',
        backgroundColor: warnaUtama,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(12),
      );
    }
  }

  void _konfirmasiHapus(FilmController c, Film film) {
    Get.dialog(
      AlertDialog(
        backgroundColor: Colors.white,
        title: const Text('Konfirmasi', style: TextStyle(color: warnaTeks)),
        content: Text(
          'Hapus film ${film.judul}?',
          style: const TextStyle(color: warnaTeks),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('BATAL', style: TextStyle(color: warnaUtama)),
          ),

          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: warnaUtama,
              foregroundColor: Colors.white,
            ),
            onPressed: () {
              c.hapusFilm(film.id);
              Get.back();

              Get.snackbar(
                'Film dihapus',
                '"${film.judul}" berhasil dihapus',
                backgroundColor: Colors.red,
                colorText: Colors.white,
                snackPosition: SnackPosition.BOTTOM,
                margin: const EdgeInsets.all(12),
              );
            },
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}
