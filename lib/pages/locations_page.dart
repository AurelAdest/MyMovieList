import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';

import '../controllers/film_controller.dart';
import '../models/film_location.dart';
import '../theme/app_colors.dart';
import 'map_picker_page.dart';

class LocationsPage extends StatefulWidget {
  const LocationsPage({super.key});

  @override
  State<LocationsPage> createState() => _LocationsPageState();
}

class _LocationsPageState extends State<LocationsPage> {
  String? _selectedFilmId;

  Future<void> _pickLocation(
    BuildContext context,
    FilmController controller,
    String? filmId,
  ) async {
    if (filmId == null) {
      Get.snackbar(
        'Film belum tersedia',
        'Tambahkan film sebelum menyimpan lokasi.',
        backgroundColor: AppColors.primary,
        colorText: Colors.white,
      );
      return;
    }

    final location = await Navigator.of(context).push<PickedFilmLocation>(
      MaterialPageRoute(
        builder: (_) =>
            MapPickerPage(existingLocations: controller.daftarLokasi.toList()),
      ),
    );
    if (location == null) return;

    try {
      await controller.tambahLokasi(
        filmId: filmId,
        address: location.address,
        latitude: location.latitude,
        longitude: location.longitude,
      );
      if (!mounted) return;
      Get.snackbar(
        'Lokasi tersimpan',
        'Lokasi berhasil dikaitkan dengan film.',
        backgroundColor: AppColors.primary,
        colorText: Colors.white,
      );
    } catch (error) {
      if (mounted) {
        Get.snackbar(
          'Gagal menyimpan lokasi',
          error.toString(),
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    }
  }

  Future<void> _confirmDelete(
    BuildContext context,
    FilmController controller,
    FilmLocation location,
  ) async {
    final hapus = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
      backgroundColor: AppColors.surface,
        title: const Text('Hapus lokasi?'),
        content: Text('Lokasi untuk "${location.filmJudul}" akan dihapus.'),
        actions: [
          TextButton(
            style: TextButton.styleFrom(foregroundColor: AppColors.primary),
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
            ),
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
    if (hapus == true) {
      try {
        await controller.hapusLokasi(location.id);
      } catch (error) {
        if (mounted) {
          Get.snackbar(
            'Gagal menghapus lokasi',
            error.toString(),
            backgroundColor: Colors.red,
            colorText: Colors.white,
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<FilmController>();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Lokasi Film'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: Obx(() {
        final films = controller.daftarFilm;
        final selectedFilmId = films.any((film) => film.id == _selectedFilmId)
            ? _selectedFilmId
            : (films.isEmpty ? null : films.first.id);

        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: DropdownButtonFormField<String>(
                initialValue: selectedFilmId,
                decoration: const InputDecoration(
                  labelText: 'Kaitkan lokasi dengan film',
                  border: OutlineInputBorder(),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: AppColors.muted),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: AppColors.primary,
                      width: 2,
                    ),
                  ),
                  filled: true,
                  fillColor: AppColors.surface,
                ),
                items: [
                  for (final film in films)
                    DropdownMenuItem(value: film.id, child: Text(film.judul)),
                ],
                onChanged: films.isEmpty
                    ? null
                    : (id) => setState(() => _selectedFilmId = id),
              ),
            ),
            Expanded(
              child: controller.daftarLokasi.isEmpty
                  ? const Center(
                      child: Padding(
                        padding: EdgeInsets.all(24),
                        child: Text(
                          'Belum ada lokasi. Tekan + lalu pilih titik di peta.',
                          textAlign: TextAlign.center,
                        ),
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 88),
                      itemCount: controller.daftarLokasi.length,
                      itemBuilder: (context, index) {
                        final location = controller.daftarLokasi[index];
                        return Card(
                          color: AppColors.surface,
                          surfaceTintColor: Colors.transparent,
                          child: ListTile(
                            leading: const Icon(
                              Icons.location_on,
                              color: AppColors.primary,
                            ),
                            title: Text(location.filmJudul),
                            subtitle: Text(
                              '${location.address}\n'
                              '${location.latitude.toStringAsFixed(6)}, '
                              '${location.longitude.toStringAsFixed(6)}',
                            ),
                            isThreeLine: true,
                            trailing: IconButton(
                              tooltip: 'Hapus lokasi',
                              icon: const Icon(Icons.delete_outline),
                              onPressed: () =>
                                  _confirmDelete(context, controller, location),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        );
      }),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        tooltip: 'Pilih lokasi di peta',
        onPressed: () {
          final filmId =
              controller.daftarFilm.any((film) => film.id == _selectedFilmId)
              ? _selectedFilmId
              : (controller.daftarFilm.isEmpty
                    ? null
                    : controller.daftarFilm.first.id);
          _pickLocation(context, controller, filmId);
        },
        child: const Icon(Icons.add_location_alt),
      ),
    );
  }
}
