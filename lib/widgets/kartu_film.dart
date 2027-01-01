// Widget reusable: poster, kartu film list, dan kartu mini Beranda.
import 'dart:convert';

import 'package:cross_file/cross_file.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/foundation.dart';

import '../models/film.dart';
import '../theme/app_colors.dart';
import '../utils/format_tanggal.dart';
import 'chip_filter.dart';

class PosterFilm extends StatelessWidget {
  final Film film;
  final double width;
  final double height;
  final String? heroTag;

  const PosterFilm({
    super.key,
    required this.film,
    required this.width,
    required this.height,
    this.heroTag,
  });

  Widget _placeholder() {
    return Container(
      width: width,
      height: height,
      color: Colors.grey.shade300,
      child: Icon(Icons.movie, size: 36, color: Colors.grey.shade600),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isi = _bangunPoster();
    final tag = heroTag;

    return tag == null ? isi : Hero(tag: tag, child: isi);
  }

  Widget _bangunPoster() {
    final path = film.posterPath;

    if (path == null || path.isEmpty) {
      return _placeholder();
    }

    // Membaca poster Base64 yang disimpan saat aplikasi berjalan di Web.
    if (kIsWeb && path.startsWith('data:image/')) {
      try {
        final bagianBase64 = path.split(',').last;

        return Image.memory(
          base64Decode(bagianBase64),
          width: width,
          height: height,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => _placeholder(),
        );
      } catch (_) {
        return _placeholder();
      }
    }

    // Membaca poster berupa file lokal di Android.
    return FutureBuilder<Uint8List>(
      future: XFile(path).readAsBytes(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return SizedBox(
            width: width,
            height: height,
            child: const Center(child: CircularProgressIndicator()),
          );
        }

        if (!snapshot.hasData) {
          return _placeholder();
        }

        return Image.memory(
          snapshot.data!,
          width: width,
          height: height,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => _placeholder(),
        );
      },
    );
  }
}

class KartuFilm extends StatelessWidget {
  final Film film;
  final VoidCallback onTap;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final VoidCallback onLongPress;
  final VoidCallback onDoubleTap;
  final String heroTag;

  const KartuFilm({
    super.key,
    required this.film,
    required this.onTap,
    required this.onEdit,
    required this.onDelete,
    required this.onLongPress,
    required this.onDoubleTap,
    required this.heroTag,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      surfaceTintColor: Colors.transparent,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        onLongPress: onLongPress,
        onDoubleTap: onDoubleTap,
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: PosterFilm(
                  film: film,
                  width: 64,
                  height: 90,
                  heroTag: heroTag,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      film.judul,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      film.genre,
                      style: TextStyle(
                        color: warnaGenre(film.genre),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      formatTanggal(film.tglTonton),
                      style: TextStyle(color: Colors.grey.shade600),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.star, color: Colors.amber),
              const SizedBox(width: 2),
              Text(
                film.rating.toStringAsFixed(1),
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(width: 4),
              IconButton(
                tooltip: 'Edit ${film.judul}',
                onPressed: onEdit,
                icon: const Icon(Icons.edit_outlined),
                color: AppColors.primary,
                visualDensity: VisualDensity.compact,
              ),
              IconButton(
                tooltip: 'Hapus ${film.judul}',
                onPressed: onDelete,
                icon: const Icon(Icons.delete_outline),
                color: AppColors.primary,
                visualDensity: VisualDensity.compact,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class KartuFilmMini extends StatelessWidget {
  final Film film;
  final VoidCallback onTap;
  final String heroTag;

  const KartuFilmMini({
    super.key,
    required this.film,
    required this.onTap,
    required this.heroTag,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 130,
      child: Card(
        color: AppColors.surface,
        surfaceTintColor: Colors.transparent,
        margin: EdgeInsets.zero,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: PosterFilm(
                  film: film,
                  width: double.infinity,
                  height: double.infinity,
                  heroTag: heroTag,
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(8, 6, 8, 2),
                child: Text(
                  film.judul,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(8, 0, 8, 6),
                child: Row(
                  children: [
                    const Icon(Icons.star, size: 14, color: Colors.amber),
                    const SizedBox(width: 2),
                    Text(film.rating.toStringAsFixed(1)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
