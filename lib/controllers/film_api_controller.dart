import 'package:get/get.dart';

import '../services/film_api_service.dart';

class FilmApiController extends GetxController {
  final FilmApiService _service = FilmApiService();

  final daftarFilmApi = <Map<String, dynamic>>[].obs;
  final isLoadingApi = false.obs;
  final errorApi = ''.obs;

  @override
  void onInit() {
    super.onInit();
    muatFilmApi();
  }

  Future<void> muatFilmApi() async {
    isLoadingApi.value = true;
    errorApi.value = '';

    try {
      final data = await _service.getFilm();
      daftarFilmApi.assignAll(data);
    } catch (e) {
      _setError(e);
    } finally {
      isLoadingApi.value = false;
    }
  }

  Future<void> tambahFilmApi({
    required String judul,
    required String genre,
    required num rating,
    required String catatan,
  }) async {
    try {
      await _service.tambahFilm({
        'judul': judul,
        'genre': genre,
        'rating': rating,
        'catatan': catatan,
      });

      await _refreshAfterMutation();
    } catch (e) {
      _setError(e);
      rethrow;
    }
  }

  Future<void> updateFilmApi({
    required String id,
    required String judul,
    required String genre,
    required num rating,
    required String catatan,
  }) async {
    try {
      await _service.updateFilm(id, {
        'judul': judul,
        'genre': genre,
        'rating': rating,
        'catatan': catatan,
      });

      await _refreshAfterMutation();
    } catch (e) {
      _setError(e);
      rethrow;
    }
  }

  Future<void> hapusFilmApi(String id) async {
    try {
      await _service.hapusFilm(id);
      await _refreshAfterMutation();
    } catch (e) {
      _setError(e);
      rethrow;
    }
  }

  Future<void> _refreshAfterMutation() async {
    isLoadingApi.value = true;
    errorApi.value = '';
    try {
      final data = await _service.getFilm();
      daftarFilmApi.assignAll(data);
    } catch (error) {
      _setError(error);
      rethrow;
    } finally {
      isLoadingApi.value = false;
    }
  }

  void _setError(Object error) {
    errorApi.value = error.toString();
  }
}
