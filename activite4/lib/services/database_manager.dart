import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../modele/redacteur.dart';

class DatabaseManager {
  static Database? _database;

  static Future<Database> get database async {
    if (_database != null) {
      return _database!;
    }

    _database = await _initDatabase();
    return _database!;
  }

  static Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'redacteurs.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE redacteurs(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            nom TEXT,
            prenom TEXT,
            email TEXT
          )
        ''');
      },
    );
  }
  static Future<int> insertRedacteur(Redacteur redacteur) async {
  final db = await database;

  return await db.insert(
    'redacteurs',
    redacteur.toMap(),
    conflictAlgorithm: ConflictAlgorithm.replace,
  );
}
static Future<List<Redacteur>> getAllRedacteurs() async {
  final db = await database;

  final List<Map<String, dynamic>> maps = await db.query('redacteurs');

  return List.generate(maps.length, (index) {
    return Redacteur(
      id: maps[index]['id'],
      nom: maps[index]['nom'],
      prenom: maps[index]['prenom'],
      email: maps[index]['email'],
    );
  });
}
static Future<int> updateRedacteur(Redacteur redacteur) async {
  final db = await database;

  return await db.update(
    'redacteurs',
    redacteur.toMap(),
    where: 'id = ?',
    whereArgs: [redacteur.id],
  );
}
static Future<int> deleteRedacteur(int id) async {
  final db = await database;

  return await db.delete(
    'redacteurs',
    where: 'id = ?',
    whereArgs: [id],
  );
}
}