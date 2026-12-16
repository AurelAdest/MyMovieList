import 'package:flutter/material.dart';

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
          onBatal: () => Navigator.pop(context),
          onSubmit: (hasil) {
            Navigator.pop(context, hasil);
          },
        ),
      ),
    );
  }
}
