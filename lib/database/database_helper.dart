import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../models/doa_data.dart';
import '../models/doa_model.dart';

class DatabaseHelper {
  DatabaseHelper._internal();

  static final DatabaseHelper instance = DatabaseHelper._internal();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;

    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final path = join(
      await getDatabasesPath(),
      'doa_harian.db',
    );

    return await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE doa(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        judul TEXT NOT NULL,
        arab TEXT NOT NULL,
        latin TEXT NOT NULL,
        arti TEXT NOT NULL,
        favorite INTEGER NOT NULL DEFAULT 0
      )
    ''');

    await _insertDefaultData(db);
  }

  Future<void> _onOpen(Database db) async {
    final result = await db.rawQuery("SELECT COUNT(*) as total FROM doa");

    int total = Sqflite.firstIntValue(result) ?? 0;

    if (total == 0) {
      await _insertDefaultData(db);
    }
  }

  Future<void> _insertDefaultData(Database db) async {
    for (final doa in defaultDoaList) {
      await db.insert("doa", {
        "judul": doa.judul,
        "arab": doa.arab,
        "latin": doa.latin,
        "arti": doa.arti,
        "favorite": doa.favorite,
      });
    }
  }

  // ================= CREATE =================

  Future<int> insertDoa(Doa doa) async {
    final db = await database;

    return await db.insert(
      "doa",
      doa.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // ================= READ =================

  Future<List<Doa>> getAllDoa() async {
    final db = await database;

    final result = await db.query(
      "doa",
      orderBy: "id DESC",
    );

    return result.map((e) => Doa.fromMap(e)).toList();
  }

  Future<Doa?> getDoaById(int id) async {
    final db = await database;

    final result = await db.query(
      "doa",
      where: "id=?",
      whereArgs: [id],
    );

    if (result.isEmpty) return null;

    return Doa.fromMap(result.first);
  }

  // ================= UPDATE =================

  Future<int> updateDoa(Doa doa) async {
    final db = await database;

    return await db.update(
      "doa",
      doa.toMap(),
      where: "id=?",
      whereArgs: [doa.id],
    );
  }

  // ================= DELETE =================

  Future<int> deleteDoa(int id) async {
    final db = await database;

    return await db.delete(
      "doa",
      where: "id=?",
      whereArgs: [id],
    );
  }

  // ================= SEARCH =================

  Future<List<Doa>> searchDoa(String keyword) async {
    final db = await database;

    final result = await db.query(
      "doa",
      where: '''
        judul LIKE ?
        OR latin LIKE ?
        OR arti LIKE ?
      ''',
      whereArgs: [
        "%$keyword%",
        "%$keyword%",
        "%$keyword%",
      ],
    );

    return result.map((e) => Doa.fromMap(e)).toList();
  }

  // ================= FAVORITE =================

  Future<void> toggleFavorite(Doa doa) async {
    final db = await database;

    await db.update(
      "doa",
      {
        "favorite": doa.favorite == 1 ? 0 : 1,
      },
      where: "id=?",
      whereArgs: [doa.id],
    );
  }

  Future<List<Doa>> getFavoriteDoa() async {
    final db = await database;

    final result = await db.query(
      "doa",
      where: "favorite=1",
      orderBy: "id DESC",
    );

    return result.map((e) => Doa.fromMap(e)).toList();
  }
}