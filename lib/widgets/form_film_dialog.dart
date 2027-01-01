// Widget reusable: form film (Judul, Catatan, Genre, Rating, Tanggal).
// Dipakai bersama oleh Dialog Tambah dan halaman Edit agar tidak duplikat kode.
import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';

import '../models/film.dart';
import '../theme/app_colors.dart';
import '../utils/format_tanggal.dart';

const List<String> daftarGenre = [
  'Action',
  'Drama',
  'Comedy',
  'Horror',
  'Sci-Fi',
];

class FormFilm extends StatefulWidget {
  final Film? filmAwal;
  final String labelSubmit;
  final ValueChanged<Film> onSubmit;
  final VoidCallback onBatal;

  const FormFilm({
    super.key,
    this.filmAwal,
    required this.labelSubmit,
    required this.onSubmit,
    required this.onBatal,
  });

  @override
  State<FormFilm> createState() => _FormFilmState();
}

class _FormFilmState extends State<FormFilm> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _judulCtrl;
  late final TextEditingController _catatanCtrl;
  late String _genre;
  late double _rating;
  late DateTime _tanggal;

  @override
  void initState() {
    super.initState();
    final awal = widget.filmAwal;
    _judulCtrl = TextEditingController(text: awal?.judul ?? '');
    _catatanCtrl = TextEditingController(text: awal?.catatan ?? '');
    _genre = awal?.genre ?? daftarGenre.first;
    _rating = awal?.rating ?? 5.0;
    _tanggal = awal?.tglTonton ?? DateTime.now();
  }

  @override
  void dispose() {
    _judulCtrl.dispose();
    _catatanCtrl.dispose();
    super.dispose();
  }

  String? _validasiJudul(String? value) {
    final judul = value?.trim() ?? '';
    if (judul.isEmpty) return 'Judul wajib diisi';
    if (judul.length < 2) return 'Judul minimal 2 karakter';
    return null;
  }

  Future<void> _pilihTanggal() async {
    final dipilih = await showDatePicker(
      context: context,
      initialDate: _tanggal,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (dipilih != null && mounted) {
      setState(() => _tanggal = dipilih);
    }
  }

  void _kirim() {
    if (!_formKey.currentState!.validate()) {
      Get.snackbar(
        'Validasi gagal',
        'Judul wajib diisi minimal 2 karakter',
        backgroundColor: AppColors.primary,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(12),
      );
      return;
    }
    final awal = widget.filmAwal;
    widget.onSubmit(
      Film(
        id: awal?.id ?? DateTime.now().microsecondsSinceEpoch.toString(),
        judul: _judulCtrl.text.trim(),
        genre: _genre,
        rating: _rating,
        tglTonton: _tanggal,
        catatan: _catatanCtrl.text.trim(),
        posterPath: awal?.posterPath,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextFormField(
            controller: _judulCtrl,
            cursorColor: AppColors.primary,
            decoration: _decoration('Judul'),
            validator: _validasiJudul,
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _catatanCtrl,
            maxLines: 3,
            cursorColor: AppColors.primary,
            decoration: _decoration('Catatan', alignLabelWithHint: true),
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            initialValue: _genre,
            isExpanded: true,
            decoration: _decoration('Genre'),
            items: daftarGenre
                .map((g) => DropdownMenuItem(value: g, child: Text(g)))
                .toList(),
            onChanged: (value) {
              if (value != null) setState(() => _genre = value);
            },
          ),
          const SizedBox(height: 12),
          Text('Rating: ${_rating.toStringAsFixed(1)}'),
          Slider(
            value: _rating,
            min: 0,
            max: 10,
            divisions: 20, // step 0.5
            label: _rating.toStringAsFixed(1),
            activeColor: AppColors.primary,
            thumbColor: AppColors.primary,
            onChanged: (value) => setState(() => _rating = value),
          ),
          OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.primary,
              side: const BorderSide(color: AppColors.primary),
            ),
            onPressed: _pilihTanggal,
            icon: const Icon(Icons.calendar_today),
            label: Text(formatTanggal(_tanggal)),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton(
                style: TextButton.styleFrom(
                  foregroundColor: AppColors.primary,
                ),
                onPressed: widget.onBatal,
                child: const Text('BATAL'),
              ),
              const SizedBox(width: 8),
              FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                ),
                onPressed: _kirim,
                child: Text(widget.labelSubmit),
              ),
            ],
          ),
        ],
      ),
    );
  }

  InputDecoration _decoration(
    String label, {
    bool alignLabelWithHint = false,
  }) {
    return InputDecoration(
      labelText: label,
      alignLabelWithHint: alignLabelWithHint,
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
}
