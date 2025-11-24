import 'package:flutter/material.dart';
import '../database/database_helper.dart';

class TaskProvider with ChangeNotifier {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;
  List<Map<String, dynamic>> _tasks = [];

  List<Map<String, dynamic>> get tasks => _tasks;

  Future<void> fetchTasks() async {
    final db = await _dbHelper.database;
    _tasks = await db.query('tasks');
    notifyListeners();
  }

  Future<void> addTask(Map<String, dynamic> task) async {
    final db = await _dbHelper.database;
    await db.insert('tasks', task);
    await fetchTasks();
  }

  Future<void> toggleTaskCompletion(int id, bool isCompleted) async {
    final db = await _dbHelper.database;
    await db.update(
      'tasks',
      {'is_completed': isCompleted ? 1 : 0},
      where: 'id = ?',
      whereArgs: [id],
    );
    await fetchTasks();
  }

  Future<void> deleteTask(int id) async {
    final db = await _dbHelper.database;
    await db.delete('tasks', where: 'id = ?', whereArgs: [id]);
    await fetchTasks();
  }
}
