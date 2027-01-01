// Halaman kamera: preview, switch kamera, capture, dan pakai foto sebagai poster.
import 'dart:typed_data';

import 'package:camera/camera.dart';
import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';

import '../controllers/film_controller.dart';
import '../theme/app_colors.dart';

const Color warnaPrimary = AppColors.primary;
const Color warnaBackground = AppColors.background;
const Color warnaCard = AppColors.surface;
const Color warnaText = AppColors.text;

class KameraFilmPage extends StatefulWidget {
  final String filmId;

  const KameraFilmPage({super.key, required this.filmId});

  @override
  State<KameraFilmPage> createState() => _KameraFilmPageState();
}

class _KameraFilmPageState extends State<KameraFilmPage> {
  List<CameraDescription> _daftarKamera = [];
  CameraController? _kontroler;
  XFile? _foto;
  String? _pesanError;
  bool _sibuk = false;

  @override
  void initState() {
    super.initState();
    _mulai();
  }

  @override
  void dispose() {
    _kontroler?.dispose();
    super.dispose();
  }

  void _setError(String pesan) {
    if (!mounted) return;
    setState(() => _pesanError = pesan);
  }

  Future<void> _mulai() async {
    try {
      _daftarKamera = await availableCameras();

      if (_daftarKamera.isEmpty) {
        _setError('Kamera tidak ditemukan di perangkat ini.');
        return;
      }

      await _pasangKamera(CameraLensDirection.back);
    } on CameraException catch (e) {
      _setError(e.description ?? e.code);
    }
  }

  Future<void> _pasangKamera(CameraLensDirection arah) async {
    CameraDescription? ditemukan;

    for (final k in _daftarKamera) {
      if (k.lensDirection == arah) {
        ditemukan = k;
        break;
      }
    }

    final deskripsi = ditemukan ?? _daftarKamera.first;

    final lama = _kontroler;

    if (mounted) {
      setState(() => _kontroler = null);
    }

    await WidgetsBinding.instance.endOfFrame;
    await lama?.dispose();

    final baru = CameraController(
      deskripsi,
      ResolutionPreset.medium,
      enableAudio: false,
    );

    try {
      await baru.initialize();
    } on CameraException catch (e) {
      await baru.dispose();
      _setError(e.description ?? e.code);
      return;
    }

    if (!mounted) {
      await baru.dispose();
      return;
    }

    setState(() => _kontroler = baru);
  }

  Future<void> _gantiKamera() async {
    final kontroler = _kontroler;

    if (kontroler == null || _sibuk || _daftarKamera.length < 2) {
      return;
    }

    final sekarang = kontroler.description.lensDirection;

    final target = sekarang == CameraLensDirection.back
        ? CameraLensDirection.front
        : CameraLensDirection.back;

    if (!_daftarKamera.any((k) => k.lensDirection == target)) {
      return;
    }

    _sibuk = true;
    await _pasangKamera(target);
    _sibuk = false;
  }

  Future<void> _ambilFoto() async {
    final kontroler = _kontroler;

    if (kontroler == null ||
        !kontroler.value.isInitialized ||
        kontroler.value.isTakingPicture ||
        _sibuk) {
      return;
    }

    try {
      final hasil = await kontroler.takePicture();

      if (!mounted) return;

      setState(() => _foto = hasil);
    } on CameraException catch (e) {
      Get.snackbar(
        'Gagal mengambil foto',
        e.description ?? e.code,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  // Fungsi untuk menampilkan foto agar bisa digunakan di Web dan Android.
  Widget _gambarFoto(XFile foto, {required BoxFit fit}) {
    return FutureBuilder<Uint8List>(
      future: foto.readAsBytes(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
            child: CircularProgressIndicator(color: warnaPrimary),
          );
        }

        if (!snapshot.hasData) {
          return const Center(
            child: Icon(Icons.broken_image, color: warnaText),
          );
        }

        return Image.memory(snapshot.data!, fit: fit);
      },
    );
  }

  void _lihatFoto() {
    final foto = _foto;

    if (foto == null) return;

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: warnaCard,
      builder: (sheetContext) => SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ConstrainedBox(
                constraints: BoxConstraints(
                  maxHeight: MediaQuery.of(sheetContext).size.height * 0.6,
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: _gambarFoto(foto, fit: BoxFit.contain),
                ),
              ),

              const SizedBox(height: 16),

              FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: warnaPrimary,
                  foregroundColor: Colors.white,
                ),
                onPressed: () => _gunakanFoto(foto),
                child: const Text('Gunakan Foto Ini'),
              ),

              const SizedBox(height: 8),

              OutlinedButton(
                style: OutlinedButton.styleFrom(
                  foregroundColor: warnaPrimary,
                  side: const BorderSide(color: warnaPrimary),
                ),
                onPressed: () => Get.back(),
                child: const Text('Close'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _gunakanFoto(XFile foto) async {
    try {
      await Get.find<FilmController>().setPosterPath(widget.filmId, foto);

      if (!mounted) return;

      Get.back();
      Get.back();

      Get.snackbar(
        'Poster diperbarui',
        'Foto berhasil dipakai sebagai poster',
        backgroundColor: warnaPrimary,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(12),
      );
    } catch (e) {
      Get.snackbar(
        'Gagal menyimpan poster',
        'Terjadi kesalahan saat menyimpan foto: $e',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  Widget _bangunBody() {
    if (_pesanError != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(
            _pesanError!,
            textAlign: TextAlign.center,
            style: const TextStyle(color: warnaText),
          ),
        ),
      );
    }

    final kontroler = _kontroler;

    if (kontroler == null || !kontroler.value.isInitialized) {
      return const Center(
        child: CircularProgressIndicator(color: warnaPrimary),
      );
    }

    final foto = _foto;

    return Stack(
      children: [
        Positioned.fill(child: Center(child: CameraPreview(kontroler))),

        if (foto != null)
          Positioned(
            top: 16,
            right: 16,
            child: GestureDetector(
              onTap: _lihatFoto,
              child: Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  border: Border.all(color: warnaPrimary, width: 2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: _gambarFoto(foto, fit: BoxFit.cover),
                ),
              ),
            ),
          ),

        Positioned(
          left: 0,
          right: 0,
          bottom: 32,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              IconButton(
                iconSize: 32,
                color: Colors.white,
                tooltip: 'Ganti kamera',
                icon: const Icon(Icons.cameraswitch),
                onPressed: _gantiKamera,
              ),

              Material(
                color: warnaCard,
                shape: const CircleBorder(),
                child: InkWell(
                  customBorder: const CircleBorder(),
                  onTap: _ambilFoto,
                  child: const SizedBox(
                    width: 72,
                    height: 72,
                    child: Icon(
                      Icons.camera_alt,
                      size: 36,
                      color: warnaPrimary,
                    ),
                  ),
                ),
              ),

              const SizedBox(width: 48),
            ],
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: warnaBackground,
      appBar: AppBar(
        title: const Text('Ambil Foto Poster'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: _bangunBody(),
    );
  }
}
