import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:mymovielist/services/film_api_service.dart';

class _StubClient extends http.BaseClient {
  _StubClient(this._response);

  final http.Response _response;

  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) async {
    return http.StreamedResponse(
      Stream.value(utf8.encode(_response.body)),
      _response.statusCode,
      headers: _response.headers,
      request: request,
    );
  }
}

void main() {
  const endpoint = 'https://mock.example/films';

  test('accepts a successful 2xx list response', () async {
    final service = FilmApiService(
      client: _StubClient(http.Response('[{"id":"1","judul":"Film"}]', 206)),
      endpoint: endpoint,
    );

    expect(await service.getFilm(), [
      {'id': '1', 'judul': 'Film'},
    ]);
  });

  test('accepts an empty 204 delete response', () async {
    final service = FilmApiService(
      client: _StubClient(http.Response('', 204)),
      endpoint: endpoint,
    );

    await expectLater(service.hapusFilm('film-1'), completes);
  });

  test('rejects non-2xx mutation responses', () async {
    final service = FilmApiService(
      client: _StubClient(http.Response('service unavailable', 503)),
      endpoint: endpoint,
    );

    await expectLater(
      service.tambahFilm({'judul': 'Film'}),
      throwsA(
        isA<Exception>().having(
          (error) => error.toString(),
          'message',
          contains('HTTP 503'),
        ),
      ),
    );
  });
}
