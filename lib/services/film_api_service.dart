import 'dart:convert';

import 'package:http/http.dart' as http;

class FilmApiService {
  static const String baseUrl =
      'https://6b0e486b9c7de9cee406062c.mockapi.io/film';

  Future<List<Map<String, dynamic>>> getFilm() async {
    final response = await http.get(Uri.parse(baseUrl));

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);

      return data.map((item) => Map<String, dynamic>.from(item)).toList();
    }

    throw Exception('Gagal mengambil data film');
  }

  Future<Map<String, dynamic>> tambahFilm(Map<String, dynamic> data) async {
    final response = await http.post(
      Uri.parse(baseUrl),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(data),
    );

    if (response.statusCode == 201) {
      return jsonDecode(response.body);
    }

    throw Exception('Gagal menambahkan film');
  }

  Future<Map<String, dynamic>> updateFilm(
    String id,
    Map<String, dynamic> data,
  ) async {
    final response = await http.put(
      Uri.parse('$baseUrl/$id'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(data),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    }

    throw Exception('Gagal memperbarui film');
  }

  Future<void> hapusFilm(String id) async {
    final response = await http.delete(Uri.parse('$baseUrl/$id'));

    if (response.statusCode != 200) {
      throw Exception('Gagal menghapus film');
    }
  }
}
