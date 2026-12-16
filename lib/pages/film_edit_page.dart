// Halaman Edit film: form pre-filled, tombol BATAL dan PERBARUI.
// Hasil edit dikirim balik ke halaman sebelumnya lewat Get.back(result: ...).
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../models/film.dart';
import '../widgets/form_film_dialog.dart';

class FilmEditPage extends StatelessWidget {
  final Film film;

  const FilmEditPage({super.key, required this.film});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Edit Film')),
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
