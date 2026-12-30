import 'package:sqflite/sqflite.dart';
import 'package:praktikum_provider_tugas/helpers/database_helper.dart';
import 'package:praktikum_provider_tugas/models/task.dart';

class TaskRepository {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;

  Future<int> insertTask(Task task) async {
    final db = await _dbHelper.database;
    return await db.insert(
      'tasks',
      task.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<Task>> getAllTasks() async {
    final db = await _dbHelper.database;
    final rows = await db.query(
      'tasks',
      orderBy: 'id DESC',
    );
    return rows.map((row) => Task.fromMap(row)).toList();
  }

  Future<int> updateTask(Task task) async {
    if (task.id == null) return 0;
    final db = await _dbHelper.database;
    return await db.update(
      'tasks',
      task.toMap(),
      where: 'id = ?',
      whereArgs: [task.id],
    );
  }

  Future<int> deleteTask(int id) async {
    final db = await _dbHelper.database;
    return await db.delete(
      'tasks',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<int> markAsSynced(int id) async {
    final db = await _dbHelper.database;
    return await db.update(
      'tasks',
      {
        'is_synced': 1,
        'updated_at': DateTime.now().toIso8601String(),
      },
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}