import 'package:flutter/material.dart';

import '../models/film.dart';
import '../widgets/chip_filter.dart';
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

  const FilmListPage({super.key, required this.daftarFilm});

  @override
  State<FilmListPage> createState() => _FilmListPageState();
}

class _FilmListPageState extends State<FilmListPage> {
  String _filterGenre = ''; // kosong = semua genre

  void _pesan(String teks) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(teks)));
  }

  void _gantiFilter(String genre) {
    setState(() {
      _filterGenre = (_filterGenre == genre) ? '' : genre;
    });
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
                    warna: const Color.fromARGB(255, 58, 102, 183),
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
          // Daftar film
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
                        onTap: () => _pesan('Tap: ${film.judul}'),
                        onLongPress: () => _pesan('Long press: ${film.judul}'),
                        onDoubleTap: () => _pesan('Double tap: ${film.judul}'),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF3A66B7),
        foregroundColor: Colors.white,
        onPressed: () => _pesan('Mau tambah film?'),
        child: const Icon(Icons.add),
      ),
    );
  }
}
