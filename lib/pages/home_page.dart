// Halaman utama: Bottom Navigation 3 tab dengan IndexedStack.

import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';

import 'beranda_page.dart';
import 'film_list_page.dart';
import 'features_page.dart';
import 'profil_page.dart';
import '../theme/app_colors.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final RxInt _indeks = 0.obs;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Obx(
        () => IndexedStack(
          index: _indeks.value,
          children: [
            const BerandaPage(),
            const FilmListPage(),
            const ProfilPage(),
            const FeaturesPage(),
          ],
        ),
      ),
      bottomNavigationBar: Obx(
        () => NavigationBar(
          backgroundColor: AppColors.surface,
          indicatorColor: AppColors.primary.withValues(alpha: 0.15),
          selectedIndex: _indeks.value,
          onDestinationSelected: (index) {
            _indeks.value = index;
          },
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined, color: AppColors.muted),
              selectedIcon: Icon(Icons.home, color: AppColors.primary),
              label: 'Beranda',
            ),
            NavigationDestination(
              icon: Icon(Icons.movie_outlined, color: AppColors.muted),
              selectedIcon: Icon(Icons.movie, color: AppColors.primary),
              label: 'Daftar Film',
            ),
            NavigationDestination(
              icon: Icon(Icons.person_outline, color: AppColors.muted),
              selectedIcon: Icon(Icons.person, color: AppColors.primary),
              label: 'Profil',
            ),
            NavigationDestination(
              icon: Icon(Icons.cloud_outlined, color: AppColors.muted),
              selectedIcon: Icon(Icons.apps, color: AppColors.primary),
              label: 'Fitur',
            ),
          ],
        ),
      ),
    );
  }
}
