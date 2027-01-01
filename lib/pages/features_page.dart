import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';

import 'film_api_page.dart';
import 'locations_page.dart';
import 'shared_film_notes_page.dart';
import '../theme/app_colors.dart';

class FeaturesPage extends StatelessWidget {
  const FeaturesPage({super.key});

  static const Color warnaUtama = AppColors.primary;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Fitur Tambahan'),
        backgroundColor: warnaUtama,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _featureCard(
            context,
            icon: Icons.cloud_download_outlined,
            title: 'Film dari MockAPI',
            description: 'Jelajahi dan kelola daftar film dari REST API.',
            onTap: () => Get.to(() => FilmApiPage()),
          ),
          _featureCard(
            context,
            icon: Icons.map_outlined,
            title: 'Lokasi Film',
            description: 'Pilih dan simpan lokasi film melalui OpenStreetMap.',
            onTap: () => Get.to(() => const LocationsPage()),
          ),
          _featureCard(
            context,
            icon: Icons.forum_outlined,
            title: 'Catatan Komunitas',
            description: 'Bagikan rekomendasi film secara real-time.',
            onTap: () => Get.to(() => const SharedFilmNotesPage()),
          ),
        ],
      ),
    );
  }

  Widget _featureCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String description,
    required VoidCallback onTap,
  }) {
    return Card(
      color: Colors.white,
      surfaceTintColor: Colors.transparent,
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        leading: CircleAvatar(
          backgroundColor: warnaUtama.withValues(alpha: 0.12),
          foregroundColor: warnaUtama,
          child: Icon(icon),
        ),
        title: Text(title),
        subtitle: Text(description),
        trailing: Icon(Icons.chevron_right, color: warnaUtama),
        onTap: onTap,
      ),
    );
  }
}
