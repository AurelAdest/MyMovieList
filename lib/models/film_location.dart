class FilmLocation {
  final int id;
  final String filmId;
  final String filmJudul;
  final String address;
  final double latitude;
  final double longitude;

  const FilmLocation({
    required this.id,
    required this.filmId,
    required this.filmJudul,
    required this.address,
    required this.latitude,
    required this.longitude,
  });

  factory FilmLocation.fromMap(Map<String, Object?> data) {
    return FilmLocation(
      id: data['id'] as int,
      filmId: data['filmId'] as String,
      filmJudul: data['filmJudul'] as String,
      address: data['address'] as String,
      latitude: (data['latitude'] as num).toDouble(),
      longitude: (data['longitude'] as num).toDouble(),
    );
  }
}
