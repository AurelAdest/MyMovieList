import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';

import '../controllers/film_api_controller.dart';
import '../theme/app_colors.dart';

class FilmApiPage extends StatelessWidget {
  FilmApiPage({super.key});

  final FilmApiController controller = Get.put(FilmApiController());

  final TextEditingController judulController = TextEditingController();

  final TextEditingController genreController = TextEditingController();

  final TextEditingController ratingController = TextEditingController();

  final TextEditingController catatanController = TextEditingController();

  InputDecoration _inputDecoration(String label) {
    return InputDecoration(
      labelText: label,
      border: const OutlineInputBorder(),
      enabledBorder: const OutlineInputBorder(
        borderSide: BorderSide(color: AppColors.muted),
      ),
      focusedBorder: const OutlineInputBorder(
        borderSide: BorderSide(color: AppColors.primary, width: 2),
      ),
      filled: true,
      fillColor: AppColors.surface,
    );
  }

  void tampilkanForm({Map<String, dynamic>? film}) {
    judulController.text = film?['judul']?.toString() ?? '';
    genreController.text = film?['genre']?.toString() ?? '';
    ratingController.text = film?['rating']?.toString() ?? '';
    catatanController.text = film?['catatan']?.toString() ?? '';

    Get.dialog(
      AlertDialog(
        backgroundColor: AppColors.surface,
        title: Text(film == null ? 'Tambah Film API' : 'Edit Film API'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: judulController,
                decoration: _inputDecoration('Judul Film'),
                cursorColor: AppColors.primary,
              ),
              TextField(
                controller: genreController,
                decoration: _inputDecoration('Genre'),
                cursorColor: AppColors.primary,
              ),
              TextField(
                controller: ratingController,
                keyboardType: TextInputType.number,
                decoration: _inputDecoration('Rating'),
                cursorColor: AppColors.primary,
              ),
              TextField(
                controller: catatanController,
                decoration: _inputDecoration('Catatan'),
                cursorColor: AppColors.primary,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            style: TextButton.styleFrom(foregroundColor: AppColors.primary),
            onPressed: () => Get.back(),
            child: const Text('Batal'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
            ),
            onPressed: () async {
              final judul = judulController.text.trim();
              final genre = genreController.text.trim();
              final rating = num.tryParse(ratingController.text);
              final catatan = catatanController.text.trim();

              if (judul.isEmpty || genre.isEmpty || rating == null) {
                Get.snackbar(
                  'Data belum lengkap',
                  'Isi judul, genre, dan rating dengan benar.',
                  backgroundColor: AppColors.primary,
                  colorText: Colors.white,
                );
                return;
              }

              try {
                if (film == null) {
                  await controller.tambahFilmApi(
                    judul: judul,
                    genre: genre,
                    rating: rating,
                    catatan: catatan,
                  );
                } else {
                  await controller.updateFilmApi(
                    id: film['id'].toString(),
                    judul: judul,
                    genre: genre,
                    rating: rating,
                    catatan: catatan,
                  );
                }

                Get.back();

                Get.snackbar(
                  'Berhasil',
                  film == null
                      ? 'Film berhasil ditambahkan.'
                      : 'Film berhasil diperbarui.',
                  backgroundColor: AppColors.primary,
                  colorText: Colors.white,
                );
              } catch (e) {
                Get.snackbar(
                  'Gagal',
                  e.toString(),
                  backgroundColor: Colors.red,
                  colorText: Colors.white,
                );
              }
            },
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Film dari MockAPI'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: Obx(() {
        if (controller.isLoadingApi.value) {
          return const Center(
            child: CircularProgressIndicator(color: AppColors.primary),
          );
        }

        if (controller.errorApi.value.isNotEmpty) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(controller.errorApi.value),
                const SizedBox(height: 12),
                FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: controller.muatFilmApi,
                  child: const Text('Coba Lagi'),
                ),
              ],
            ),
          );
        }

        if (controller.daftarFilmApi.isEmpty) {
          return const Center(child: Text('Belum ada film dari MockAPI.'));
        }

        return RefreshIndicator(
          color: AppColors.primary,
          onRefresh: controller.muatFilmApi,
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: controller.daftarFilmApi.length,
            itemBuilder: (context, index) {
              final film = controller.daftarFilmApi[index];

              return Card(
                color: AppColors.surface,
                surfaceTintColor: Colors.transparent,
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  title: Text(film['judul']?.toString() ?? ''),
                  subtitle: Text(
                    '${film['genre']} • Rating: ${film['rating']}\n'
                    '${film['catatan'] ?? ''}',
                  ),
                  isThreeLine: true,
                  trailing: PopupMenuButton<String>(
                    onSelected: (pilihan) {
                      if (pilihan == 'edit') {
                        tampilkanForm(film: film);
                      } else if (pilihan == 'hapus') {
                        Get.defaultDialog(
                          title: 'Hapus Film',
                          middleText: 'Yakin ingin menghapus film ini?',
                          textCancel: 'Batal',
                          textConfirm: 'Hapus',
                          buttonColor: AppColors.primary,
                          cancelTextColor: AppColors.primary,
                          confirmTextColor: Colors.white,
                          onConfirm: () async {
                            try {
                              await controller.hapusFilmApi(
                                film['id'].toString(),
                              );
                              Get.back();
                              Get.snackbar(
                                'Berhasil',
                                'Film berhasil dihapus.',
                                backgroundColor: AppColors.primary,
                                colorText: Colors.white,
                              );
                            } catch (e) {
                              Get.back();
                              Get.snackbar(
                                'Gagal',
                                e.toString(),
                                backgroundColor: Colors.red,
                                colorText: Colors.white,
                              );
                            }
                          },
                        );
                      }
                    },
                    itemBuilder: (context) => const [
                      PopupMenuItem(value: 'edit', child: Text('Edit')),
                      PopupMenuItem(value: 'hapus', child: Text('Hapus')),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      }),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        onPressed: () => tampilkanForm(),
        child: const Icon(Icons.add),
      ),
    );
  }
}
