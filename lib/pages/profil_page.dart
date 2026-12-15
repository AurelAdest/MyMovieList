import 'package:flutter/material.dart';

class ProfilPage extends StatefulWidget {
  const ProfilPage({super.key});

  @override
  State<ProfilPage> createState() => _ProfilPageState();
}

class _ProfilPageState extends State<ProfilPage> {
  // Warna utama MyMovieList
  static const Color warnaUtama = Color(0xFF3A66B7);

  final _namaCtrl = TextEditingController();
  final _nimCtrl = TextEditingController();
  final _kelasCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();

  @override
  void dispose() {
    _namaCtrl.dispose();
    _nimCtrl.dispose();
    _kelasCtrl.dispose();
    _emailCtrl.dispose();
    super.dispose();
  }

  void _simpan() {
    final semuaTerisi =
        _namaCtrl.text.trim().isNotEmpty &&
        _nimCtrl.text.trim().isNotEmpty &&
        _kelasCtrl.text.trim().isNotEmpty &&
        _emailCtrl.text.trim().isNotEmpty;

    final pesan = semuaTerisi
        ? 'Profil ${_namaCtrl.text.trim()} tersimpan'
        : 'Isi semua kolom terlebih dahulu';

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(pesan),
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
            borderSide: BorderSide(color: Colors.grey.shade400),
          ),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
          filled: true,
          fillColor: Colors.white,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
