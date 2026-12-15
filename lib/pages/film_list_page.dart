import 'package:flutter/material.dart';

import '../models/film.dart';
import '../widgets/chip_filter.dart';
import '../widgets/form_film_dialog.dart';
import '../widgets/kartu_film.dart';
import 'film_detail_page.dart';
import 'film_edit_page.dart';

class FilmListPage extends StatefulWidget {
  final List<Film> daftarFilm;
  final ValueChanged<Film> onTambah;
  final ValueChanged<Film> onUbah;
  final ValueChanged<String> onHapus;

  const FilmListPage({
    super.key,
    required this.daftarFilm,
    required this.onTambah,
    required this.onUbah,
    required this.onHapus,
  });

  @override
  State<FilmListPage> createState() => _FilmListPageState();
}

class _FilmListPageState extends State<FilmListPage> {
  static const Color warnaUtama = Color(0xFF3A66B7);
  static const Color warnaTeks = Color(0xFF26364D);

  String _filterGenre = '';

  void _pesan(String teks, {Color? warna}) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(teks),
          backgroundColor: warna ?? warnaUtama,
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  void _gantiFilter(String genre) {
    setState(() {
      _filterGenre = (_filterGenre == genre) ? '' : genre;
    });
  }

  void _tanyaTambah() {
    ScaffoldMessenger.of(context)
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
    showDialog<void>(
      context: context,
      builder: (dialogContext) => Dialog(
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
                onBatal: () => Navigator.pop(dialogContext),
                onSubmit: (film) {
                  Navigator.pop(dialogContext);
                  widget.onTambah(film);
                  _pesan(
                    'Film "${film.judul}" berhasil ditambahkan',
                    warna: Colors.green,
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _bukaDetail(Film film) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => FilmDetailPage(film: film)),
    );
  }

  Future<void> _bukaEdit(Film film) async {
    final hasil = await Navigator.push<Film>(
      context,
      MaterialPageRoute(builder: (_) => FilmEditPage(film: film)),
    );

    if (hasil == null || !mounted) return;

    widget.onUbah(hasil);

    _pesan('Film "${hasil.judul}" berhasil diperbarui', warna: warnaUtama);
  }

  void _konfirmasiHapus(Film film) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: Colors.white,
        title: const Text('Konfirmasi', style: TextStyle(color: warnaTeks)),
        content: Text(
          'Hapus film ${film.judul}?',
          style: const TextStyle(color: warnaTeks),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('BATAL', style: TextStyle(color: warnaUtama)),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: warnaUtama,
              foregroundColor: Colors.white,
            ),
            onPressed: () {
              Navigator.pop(dialogContext);
              widget.onHapus(film.id);
              _pesan(
                'Film "${film.judul}" berhasil dihapus',
                warna: Colors.red,
              );
            },
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tampil = _filterGenre.isEmpty
        ? widget.daftarFilm
        : widget.daftarFilm.where((f) => f.genre == _filterGenre).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Film')),
      body: Column(
        children: [
          // Chip filter genre
          SizedBox(
            height: 56,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChipFilter(
                    label: 'Semua',
                    aktif: _filterGenre.isEmpty,
                    warna: warnaUtama,
                    onTap: () => _gantiFilter(''),
                  ),
                ),
                for (final genre in daftarGenre)
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChipFilter(
                      label: genre,
                      aktif: _filterGenre == genre,
                      warna: warnaGenre(genre),
                      onTap: () => _gantiFilter(genre),
                    ),
                  ),
              ],
            ),
          ),

          Expanded(
            child: tampil.isEmpty
                ? const Center(
                    child: Text(
                      'Tidak ada film untuk genre ini.',
                      style: TextStyle(color: warnaTeks),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.only(bottom: 88),
                    itemCount: tampil.length,
                    itemBuilder: (context, index) {
                      final film = tampil[index];

                      return KartuFilm(
                        film: film,
                        onTap: () => _bukaDetail(film),
                        onLongPress: () => _bukaEdit(film),
                        onDoubleTap: () => _konfirmasiHapus(film),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: warnaUtama,
        foregroundColor: Colors.white,
        onPressed: _tanyaTambah,
        child: const Icon(Icons.add),
      ),
    );
  }
}
