// helper SQLite (tabel film dan lokasi).
import 'package:sqflite/sqflite.dart';

class DbHelper {
  static Database? _db;

  static Future<Database> db() async {
    return _db ??= await openDatabase(
      '${await getDatabasesPath()}/mymovielist.db',
      version: 1,
      onCreate: (db, version) => createTable(db),
    );
  }

  static Future<void> createTable(Database db) async {
    await db.execute('''
      CREATE TABLE film(
        id TEXT PRIMARY KEY,
        judul TEXT NOT NULL,
        genre TEXT NOT NULL,
        rating REAL NOT NULL,
        tglTonton TEXT NOT NULL,
        catatan TEXT,
        posterPath TEXT
      )''');

    await db.execute('''
      CREATE TABLE lokasi(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        filmId TEXT NOT NULL,
        address TEXT NOT NULL,
        latitude REAL NOT NULL,
        longitude REAL NOT NULL
      )''');
  }

  static Future<void> addItem(
    Map<String, Object?> data, {
    String tabel = 'film',
  }) async {
    await (await db()).insert(tabel, data);
  }

  static Future<List<Map<String, Object?>>> readItem({
    String tabel = 'film',
  }) async {
    return (await db()).query(tabel);
  }

  static Future<void> updateItem(String id, Map<String, Object?> data) async {
    await (await db()).update('film', data, where: 'id = ?', whereArgs: [id]);
  }

  static Future<void> deleteItem(Object id, {String tabel = 'film'}) async {
    final database = await db();

    if (tabel == 'film') {
      await database.delete('lokasi', where: 'filmId = ?', whereArgs: [id]);
    }

    await database.delete(tabel, where: 'id = ?', whereArgs: [id]);
  }

  static Future<int> addLokasi(Map<String, Object?> data) async {
    return (await db()).insert('lokasi', data);
  }

  static Future<List<Map<String, Object?>>> readLokasi() async {
    return (await db()).rawQuery('''
      SELECT lokasi.*, film.judul AS filmJudul
      FROM lokasi
      INNER JOIN film ON film.id = lokasi.filmId
      ORDER BY lokasi.id DESC
    ''');
  }

  static Future<void> deleteLokasi(int id) async {
    await (await db()).delete('lokasi', where: 'id = ?', whereArgs: [id]);
  }
}
