// Tab Profil: form biodata dengan icon prefix dan tombol Simpan.
import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';

import '../controllers/film_controller.dart';
import '../theme/app_colors.dart';

class ProfilPage extends StatefulWidget {
  const ProfilPage({super.key});

  @override
  State<ProfilPage> createState() => _ProfilPageState();
}

class _ProfilPageState extends State<ProfilPage> {
  static const Color warnaUtama = AppColors.primary;

  final _namaCtrl = TextEditingController();
  final _nimCtrl = TextEditingController();
  final _kelasCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();

    final c = Get.find<FilmController>();
    _namaCtrl.text = c.namaPengguna.value == 'Movie Lover'
        ? ''
        : c.namaPengguna.value;
  }

  @override
  void dispose() {
    _namaCtrl.dispose();
    _nimCtrl.dispose();
    _kelasCtrl.dispose();
    _emailCtrl.dispose();
    super.dispose();
  }

  void _simpan() {
    final nama = _namaCtrl.text.trim();
    final nim = _nimCtrl.text.trim();
    final kelas = _kelasCtrl.text.trim();
    final email = _emailCtrl.text.trim();

    if (nama.isEmpty || nim.isEmpty || kelas.isEmpty || email.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Isi semua kolom terlebih dahulu'),
          behavior: SnackBarBehavior.floating,
          backgroundColor: AppColors.primary,
        ),
      );
      return;
    }

    Get.find<FilmController>().simpanProfil(nama);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Profil $nama tersimpan'),
        behavior: SnackBarBehavior.floating,
        backgroundColor: warnaUtama,
      ),
    );
  }

  Widget _field(
    TextEditingController ctrl,
    String label,
    IconData ikon, {
    TextInputType? tipe,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextField(
        controller: ctrl,
        keyboardType: tipe,
        cursorColor: warnaUtama,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(ikon, color: warnaUtama),
          floatingLabelStyle: const TextStyle(color: warnaUtama),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: warnaUtama, width: 1.8),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: AppColors.muted),
          ),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
          filled: true,
          fillColor: AppColors.surface,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text(
          'Profil',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: warnaUtama,
        foregroundColor: Colors.white,
      ),

      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _field(_namaCtrl, 'Nama Lengkap', Icons.person),
          _field(_nimCtrl, 'NIM', Icons.badge, tipe: TextInputType.number),
          _field(_kelasCtrl, 'Kelas', Icons.school),
          _field(
            _emailCtrl,
            'Email',
            Icons.email,
            tipe: TextInputType.emailAddress,
          ),

          const SizedBox(height: 8),

          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: _simpan,
              style: FilledButton.styleFrom(
                backgroundColor: warnaUtama,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              icon: const Icon(Icons.save),
              label: const Text(
                'Simpan',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
