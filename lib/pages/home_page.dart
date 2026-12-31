// Halaman utama: Bottom Navigation 3 tab dengan IndexedStack.

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'beranda_page.dart';
import 'film_list_page.dart';
import 'film_api_page.dart';
import 'profil_page.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final RxInt _indeks = 0.obs;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(
        () => IndexedStack(
          index: _indeks.value,
          children: [
            const BerandaPage(),
            const FilmListPage(),
            const ProfilPage(),
            FilmApiPage(),
          ],
        ),
      ),
      bottomNavigationBar: Obx(
        () => NavigationBar(
          backgroundColor: Colors.white,
          indicatorColor: const Color(0xFF3A66B7).withValues(alpha: 0.15),
          selectedIndex: _indeks.value,
          onDestinationSelected: (index) {
            _indeks.value = index;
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
            NavigationDestination(
              icon: Icon(Icons.cloud_outlined),
              selectedIcon: Icon(Icons.cloud),
              label: 'Film API',
            ),
          ],
        ),
      ),
    );
  }
}
