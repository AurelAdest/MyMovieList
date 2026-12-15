import 'package:flutter/material.dart';

import '../models/film.dart';
import '../widgets/chip_filter.dart';
import '../widgets/form_film_dialog.dart';
import '../widgets/kartu_film.dart';

const List<String> daftarGenre = [
  'Action',
  'Drama',
  'Comedy',
  'Horror',
  'Sci-Fi',
];

class FilmListPage extends StatefulWidget {
  final List<Film> daftarFilm;
  final ValueChanged<Film> onTambah;

  const FilmListPage({
    super.key,
    required this.daftarFilm,
    required this.onTambah,
  });

  @override
  State<FilmListPage> createState() => _FilmListPageState();
}

class _FilmListPageState extends State<FilmListPage> {
  static const Color warnaUtama = Color(0xFF3A66B7);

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

                onBatal: () {
                  Navigator.pop(dialogContext);
                },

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

  @override
  Widget build(BuildContext context) {
    final tampil = _filterGenre.isEmpty
        ? widget.daftarFilm
        : widget.daftarFilm
              .where((film) => film.genre == _filterGenre)
              .toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Film')),

      body: Column(
        children: [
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
                ? const Center(child: Text('Tidak ada film untuk genre ini.'))
                : ListView.builder(
                    padding: const EdgeInsets.only(bottom: 88),
                    itemCount: tampil.length,
                    itemBuilder: (context, index) {
                      final film = tampil[index];

                      return KartuFilm(
                        film: film,

                        onTap: () {
                          _pesan('Tap: ${film.judul}');
                        },

                        onLongPress: () {
                          _pesan('Long press: ${film.judul}');
                        },

                        onDoubleTap: () {
                          _pesan('Double tap: ${film.judul}');
                        },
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
