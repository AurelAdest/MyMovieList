import 'dart:convert';

import 'package:http/http.dart' as http;

class OsmGeocodingService {
  Future<String> reverseGeocode({
    required double latitude,
    required double longitude,
  }) async {
    final uri = Uri.https('nominatim.openstreetmap.org', '/reverse', {
      'format': 'jsonv2',
      'lat': latitude.toString(),
      'lon': longitude.toString(),
      'zoom': '18',
      'addressdetails': '1',
    });
    final response = await http
        .get(uri, headers: const {'User-Agent': 'MyMovieList/1.0'})
        .timeout(const Duration(seconds: 15));

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception('Pencarian alamat gagal (HTTP ${response.statusCode}).');
    }

    final data = jsonDecode(response.body);
    if (data is! Map<String, dynamic>) {
      throw const FormatException('Respons alamat dari peta tidak valid.');
    }

    final address = data['display_name'];
    if (address is! String || address.trim().isEmpty) {
      throw const FormatException('Alamat untuk titik ini tidak ditemukan.');
    }

    return address;
  }
}
