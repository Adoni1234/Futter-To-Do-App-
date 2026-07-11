import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../models/task.dart';


class DatabaseService {
  DatabaseService._internal();
  static final DatabaseService instance = DatabaseService._internal();

  static Database? _database;

  static const String _tableName = 'tasks';

  Future<Database> get database async {
    _database ??= await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final String dbPath = await getDatabasesPath();
    final String path = join(dbPath, 'todo_app.db');

    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) {
        return db.execute('''
          CREATE TABLE $_tableName(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT NOT NULL,
            description TEXT,
            completed INTEGER NOT NULL DEFAULT 0
          )
        ''');
      },
    );
  }


  Future<int> insertTask(Task task) async {
    final db = await database;
    final map = task.toMap()..remove('id');
    return db.insert(_tableName, map);
  }

  /// Devuelve todas las tareas guardadas, más recientes primero.
  Future<List<Task>> getTasks() async {
    final db = await database;
    final maps = await db.query(_tableName, orderBy: 'id DESC');
    return maps.map((m) => Task.fromMap(m)).toList();
  }

  /// Actualiza una tarea existente (título, descripción o estado).
  Future<int> updateTask(Task task) async {
    final db = await database;
    return db.update(
      _tableName,
      task.toMap(),
      where: 'id = ?',
      whereArgs: [task.id],
    );
  }

  Future<int> deleteTask(int id) async {
    final db = await database;
    return db.delete(_tableName, where: 'id = ?', whereArgs: [id]);
  }
}
