import 'dart:convert';

import 'package:http/http.dart' as http;

class FilmApiService {
  static const String baseUrl =
      'https://6b0e486b9c7de9cee406062c.mockapi.io/film';

  FilmApiService({http.Client? client, this.endpoint = baseUrl})
    : _client = client ?? http.Client();

  final http.Client _client;
  final String endpoint;

  Future<List<Map<String, dynamic>>> getFilm() async {
    final response = await _client.get(Uri.parse(endpoint));
    _ensureSuccess(response, 'Gagal mengambil data film');
    if (response.body.isEmpty) return [];

    final data = jsonDecode(response.body);
    if (data is! List) {
      throw const FormatException('Respons daftar film dari API tidak valid.');
    }

    return data.map((item) => Map<String, dynamic>.from(item as Map)).toList();
  }

  Future<Map<String, dynamic>> tambahFilm(Map<String, dynamic> data) async {
    final response = await _client.post(
      Uri.parse(endpoint),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(data),
    );
    _ensureSuccess(response, 'Gagal menambahkan film');
    return _decodeObject(response.body);
  }

  Future<Map<String, dynamic>> updateFilm(
    String id,
    Map<String, dynamic> data,
  ) async {
    final response = await _client.put(
      Uri.parse('$endpoint/${Uri.encodeComponent(id)}'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(data),
    );
    _ensureSuccess(response, 'Gagal memperbarui film');
    return _decodeObject(response.body);
  }

  Future<void> hapusFilm(String id) async {
    final response = await _client.delete(
      Uri.parse('$endpoint/${Uri.encodeComponent(id)}'),
    );
    _ensureSuccess(response, 'Gagal menghapus film');
  }

  Map<String, dynamic> _decodeObject(String body) {
    if (body.isEmpty) return {};
    final data = jsonDecode(body);
    if (data is! Map) {
      throw const FormatException('Respons film dari API tidak valid.');
    }
    return Map<String, dynamic>.from(data);
  }

  void _ensureSuccess(http.Response response, String message) {
    if (response.statusCode >= 200 && response.statusCode < 300) return;

    final detail = response.body.isEmpty
        ? ''
        : ': ${response.body.substring(0, response.body.length.clamp(0, 300))}';
    throw Exception('$message (HTTP ${response.statusCode})$detail');
  }
}
