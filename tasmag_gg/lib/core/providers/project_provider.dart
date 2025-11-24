import 'package:flutter/material.dart';
import '../database/database_helper.dart';

class ProjectProvider with ChangeNotifier {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;
  List<Map<String, dynamic>> _projects = [];

  List<Map<String, dynamic>> get projects => _projects;

  Future<void> fetchProjects() async {
    final db = await _dbHelper.database;
    _projects = await db.query('projects');
    notifyListeners();
  }

  Future<void> addProject(Map<String, dynamic> project) async {
    final db = await _dbHelper.database;
    await db.insert('projects', project);
    await fetchProjects();
  }

  Future<void> deleteProject(int id) async {
    final db = await _dbHelper.database;
    await db.delete('projects', where: 'id = ?', whereArgs: [id]);
    await fetchProjects();
  }
}
