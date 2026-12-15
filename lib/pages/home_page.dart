import 'package:flutter/material.dart';

import '../models/film.dart';
import 'beranda_page.dart';
import 'film_list_page.dart';
import 'profil_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _indeks = 0;

  final List<Film> _daftarFilm = [
    Film(
      id: '1',
      judul: 'Interstellar',
      genre: 'Sci-Fi',
      rating: 9.0,
      tglTonton: DateTime(2026, 11, 20),
      catatan: 'Visualnya luar biasa.',
    ),
    Film(
      id: '2',
      judul: 'The Conjuring',
      genre: 'Horror',
      rating: 7.5,
      tglTonton: DateTime(2026, 11, 28),
      catatan: 'Seram tapi seru.',
    ),
    Film(
      id: '3',
      judul: 'Mad Max: Fury Road',
      genre: 'Action',
      rating: 8.5,
      tglTonton: DateTime(2026, 12, 2),
      catatan: 'Aksinya nonstop.',
    ),
    Film(
      id: '4',
      judul: 'Parasite',
      genre: 'Drama',
      rating: 9.5,
      tglTonton: DateTime(2026, 12, 8),
      catatan: 'Ceritanya sangat kuat.',
    ),
    Film(
      id: '5',
      judul: 'Superbad',
      genre: 'Comedy',
      rating: 7.0,
      tglTonton: DateTime(2026, 12, 12),
      catatan: 'Lucu, cocok buat santai.',
    ),
  ];

  void _tambahFilm(Film film) {
    setState(() {
      _daftarFilm.add(film);
    });
  }

  void _ubahFilm(Film film) {
    final indeks = _daftarFilm.indexWhere((f) => f.id == film.id);
    if (indeks >= 0) {
      setState(() => _daftarFilm[indeks] = film);
    }
  }

  void _hapusFilm(String id) {
    setState(() => _daftarFilm.removeWhere((f) => f.id == id));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _indeks,
        children: [
          BerandaPage(daftarFilm: _daftarFilm),
          FilmListPage(
            daftarFilm: _daftarFilm,
            onTambah: _tambahFilm,
            onUbah: _ubahFilm,
            onHapus: _hapusFilm,
          ),
          const ProfilPage(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _indeks,
        onDestinationSelected: (index) {
          setState(() => _indeks = index);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Beranda',
          ),
          NavigationDestination(
            icon: Icon(Icons.movie_outlined),
            selectedIcon: Icon(Icons.movie),
            label: 'Daftar Film',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}
