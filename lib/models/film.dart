// Model data Film: judul, genre, rating, tanggal tonton, catatan, poster.
class Film {
  final String id;
  final String judul;
  final String genre;
  final double rating;
  final DateTime tglTonton;
  final String catatan;
  final String? posterPath;

  Film({
    required this.id,
    required this.judul,
    required this.genre,
    required this.rating,
    required this.tglTonton,
    required this.catatan,
    this.posterPath,
  });

  // Mengubah objek Film menjadi Map untuk SQLite.
  Map<String, Object?> toMap() => {
    'id': id,
    'judul': judul,
    'genre': genre,
    'rating': rating,
    'tglTonton': tglTonton.toIso8601String(),
    'catatan': catatan,
    'posterPath': posterPath,
  };

  // Mengubah data dari SQLite menjadi objek Film.
  factory Film.fromMap(Map<String, Object?> m) => Film(
    id: m['id'] as String,
    judul: m['judul'] as String,
    genre: m['genre'] as String,
    rating: (m['rating'] as num).toDouble(),
    tglTonton: DateTime.parse(m['tglTonton'] as String),
    catatan: m['catatan'] as String? ?? '',
    posterPath: m['posterPath'] as String?,
  );

  Film copyWith({
    String? id,
    String? judul,
    String? genre,
    double? rating,
    DateTime? tglTonton,
    String? catatan,
    String? posterPath,
  }) {
    return Film(
      id: id ?? this.id,
      judul: judul ?? this.judul,
      genre: genre ?? this.genre,
      rating: rating ?? this.rating,
      tglTonton: tglTonton ?? this.tglTonton,
      catatan: catatan ?? this.catatan,
      posterPath: posterPath ?? this.posterPath,
    );
  }
}
