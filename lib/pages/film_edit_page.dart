// Halaman Edit film: form pre-filled, tombol BATAL dan PERBARUI.
// Hasil edit dikirim balik ke halaman sebelumnya lewat Get.back(result: ...).
import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';

import '../models/film.dart';
import '../theme/app_colors.dart';
import '../widgets/form_film_dialog.dart';

class FilmEditPage extends StatelessWidget {
  final Film film;

  const FilmEditPage({super.key, required this.film});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Edit Film'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: FormFilm(
          filmAwal: film,
          labelSubmit: 'PERBARUI',
          onBatal: () => Get.back(),
          onSubmit: (hasil) => Get.back(result: hasil),
        ),
      ),
    );
  }
}
