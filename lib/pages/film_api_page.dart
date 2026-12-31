import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/film_api_controller.dart';

class FilmApiPage extends StatelessWidget {
  FilmApiPage({super.key});

  final FilmApiController controller = Get.put(FilmApiController());

  final TextEditingController judulController = TextEditingController();

  final TextEditingController genreController = TextEditingController();

  final TextEditingController ratingController = TextEditingController();

  final TextEditingController catatanController = TextEditingController();

  void tampilkanForm({Map<String, dynamic>? film}) {
    judulController.text = film?['judul']?.toString() ?? '';
    genreController.text = film?['genre']?.toString() ?? '';
    ratingController.text = film?['rating']?.toString() ?? '';
    catatanController.text = film?['catatan']?.toString() ?? '';

    Get.dialog(
      AlertDialog(
        title: Text(film == null ? 'Tambah Film API' : 'Edit Film API'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: judulController,
                decoration: const InputDecoration(labelText: 'Judul Film'),
              ),
              TextField(
                controller: genreController,
                decoration: const InputDecoration(labelText: 'Genre'),
              ),
              TextField(
                controller: ratingController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Rating'),
              ),
              TextField(
                controller: catatanController,
                decoration: const InputDecoration(labelText: 'Catatan'),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Get.back(), child: const Text('Batal')),
          FilledButton(
            onPressed: () async {
              final judul = judulController.text.trim();
              final genre = genreController.text.trim();
              final rating = num.tryParse(ratingController.text);
              final catatan = catatanController.text.trim();

              if (judul.isEmpty || genre.isEmpty || rating == null) {
                Get.snackbar(
                  'Data belum lengkap',
                  'Isi judul, genre, dan rating dengan benar.',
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
                );
              } catch (e) {
                Get.snackbar('Gagal', e.toString());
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
      appBar: AppBar(title: const Text('Film dari MockAPI')),
      body: Obx(() {
        if (controller.isLoadingApi.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.errorApi.value.isNotEmpty) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(controller.errorApi.value),
                const SizedBox(height: 12),
                FilledButton(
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
          onRefresh: controller.muatFilmApi,
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: controller.daftarFilmApi.length,
            itemBuilder: (context, index) {
              final film = controller.daftarFilmApi[index];

              return Card(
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
                              );
                            } catch (e) {
                              Get.back();
                              Get.snackbar('Gagal', e.toString());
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
        onPressed: () => tampilkanForm(),
        child: const Icon(Icons.add),
      ),
    );
  }
}
