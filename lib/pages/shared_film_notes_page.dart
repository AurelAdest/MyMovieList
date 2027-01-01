import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';

import '../controllers/shared_film_notes_controller.dart';
import '../models/shared_film_note.dart';
import '../services/firebase_setup.dart';
import '../theme/app_colors.dart';

class SharedFilmNotesPage extends StatefulWidget {
  const SharedFilmNotesPage({super.key});

  @override
  State<SharedFilmNotesPage> createState() => _SharedFilmNotesPageState();
}

class _SharedFilmNotesPageState extends State<SharedFilmNotesPage> {
  SharedFilmNotesController? _controller;
  Stream<List<SharedFilmNote>>? _stream;

  @override
  void initState() {
    super.initState();
    if (!kIsWeb && FirebaseSetup.isReady) {
      _controller = Get.isRegistered<SharedFilmNotesController>()
          ? Get.find<SharedFilmNotesController>()
          : Get.put(SharedFilmNotesController());
      _stream = _controller!.streamCatatan();
    }
  }

  void _retryStream() {
    setState(() => _stream = _controller!.streamCatatan());
  }

  Future<void> _showEditor(BuildContext context, {SharedFilmNote? note}) async {
    final controller = _controller!;
    final formKey = GlobalKey<FormState>();
    final titleController = TextEditingController(
      text: note?.judulDiskusi ?? '',
    );
    final topicController = TextEditingController(text: note?.topik ?? '');
    final aliasController = TextEditingController(text: note?.namaAlias ?? '');
    final bodyController = TextEditingController(text: note?.isi ?? '');

    final values = await showModalBottomSheet<List<String>>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: AppColors.surface,
      builder: (context) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  note == null ? 'Bagikan diskusi' : 'Edit diskusi',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 16),
                _field(titleController, 'Judul diskusi'),
                _field(topicController, 'Topik film'),
                _field(aliasController, 'Nama alias fiktif'),
                _field(bodyController, 'Isi diskusi', maxLines: 4),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      style: TextButton.styleFrom(
                        foregroundColor: AppColors.primary,
                      ),
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Batal'),
                    ),
                    const SizedBox(width: 8),
                    FilledButton(
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () {
                        if (!formKey.currentState!.validate()) return;
                        Navigator.pop(context, [
                          titleController.text.trim(),
                          topicController.text.trim(),
                          bodyController.text.trim(),
                          aliasController.text.trim(),
                        ]);
                      },
                      child: const Text('Simpan'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );

    titleController.dispose();
    topicController.dispose();
    aliasController.dispose();
    bodyController.dispose();

    if (values == null) return;
    try {
      if (note == null) {
        await controller.tambahCatatan(
          judulDiskusi: values[0],
          topik: values[1],
          isi: values[2],
          namaAlias: values[3],
        );
      } else {
        await controller.updateCatatan(
          id: note.id,
          judulDiskusi: values[0],
          topik: values[1],
          isi: values[2],
          namaAlias: values[3],
        );
      }
    } on FirebaseException catch (error) {
      if (mounted) {
        _showError('Gagal menyimpan diskusi: ${error.message ?? error.code}');
      }
    } on StateError catch (error) {
      if (mounted) _showError(error.message);
    }
  }

  Future<void> _confirmDelete(BuildContext context, SharedFilmNote note) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: const Text('Hapus diskusi?'),
        content: Text('Diskusi "${note.judulDiskusi}" akan dihapus.'),
        actions: [
          TextButton(
            style: TextButton.styleFrom(
              foregroundColor: AppColors.primary,
            ),
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
            ),
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;

    try {
      await _controller!.hapusCatatan(note.id);
    } on FirebaseException catch (error) {
      if (mounted) {
        _showError('Gagal menghapus diskusi: ${error.message ?? error.code}');
      }
    } on StateError catch (error) {
      if (mounted) _showError(error.message);
    }
  }

  Widget _field(
    TextEditingController controller,
    String label, {
    int maxLines = 1,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: controller,
        maxLines: maxLines,
        decoration: InputDecoration(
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
        ),
        validator: (value) =>
            value == null || value.trim().isEmpty ? 'Wajib diisi' : null,
      ),
    );
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: Colors.red),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (kIsWeb) {
      return _unavailablePage(
        'Fitur Firebase dijalankan pada emulator atau perangkat Android/iOS.',
      );
    }
    if (!FirebaseSetup.isReady) {
      return _unavailablePage(
        FirebaseSetup.errorMessage ?? 'Firebase belum siap.',
      );
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Diskusi Film Komunitas'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: StreamBuilder<List<SharedFilmNote>>(
        stream: _stream,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return _messageState(
              'Gagal memuat diskusi: ${snapshot.error}',
              action: FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                ),
                onPressed: _retryStream,
                child: const Text('Coba lagi'),
              ),
            );
          }
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.primary),
            );
          }
          final notes = snapshot.data ?? const <SharedFilmNote>[];
          if (notes.isEmpty) {
            return const Center(
              child: Text('Belum ada diskusi. Bagikan rekomendasimu!'),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 88),
            itemCount: notes.length,
            itemBuilder: (context, index) {
              final note = notes[index];
              return Card(
                color: AppColors.surface,
                surfaceTintColor: Colors.transparent,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              note.judulDiskusi,
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                          ),
                          if (FirebaseAuth.instance.currentUser?.uid ==
                              note.pemilikId)
                            PopupMenuButton<String>(
                              onSelected: (action) {
                                if (action == 'edit') {
                                  _showEditor(context, note: note);
                                } else {
                                  _confirmDelete(context, note);
                                }
                              },
                              itemBuilder: (_) => const [
                                PopupMenuItem(
                                  value: 'edit',
                                  child: Text('Edit'),
                                ),
                                PopupMenuItem(
                                  value: 'delete',
                                  child: Text('Hapus'),
                                ),
                              ],
                            ),
                        ],
                      ),
                      Text(
                        '${note.topik} • oleh ${note.namaAlias}',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      const SizedBox(height: 8),
                      Text(note.isi),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        onPressed: () => _showEditor(context),
        tooltip: 'Tambah diskusi',
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _unavailablePage(String message) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Diskusi Film Komunitas'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: _messageState(message),
    );
  }

  Widget _messageState(String message, {Widget? action}) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(message, textAlign: TextAlign.center),
            if (action != null) ...[const SizedBox(height: 12), action],
          ],
        ),
      ),
    );
  }
}
