import 'package:flutter/material.dart';
import '../database/database_helper.dart';

class DocumentsProvider with ChangeNotifier {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;
  List<Map<String, dynamic>> _documents = [];

  List<Map<String, dynamic>> get documents => _documents;

  Future<void> fetchDocuments() async {
    final db = await _dbHelper.database;
    _documents = await db.query('documents');
    if (_documents.isEmpty) {
      // Seed some dummy data if empty
      await _seedDocuments();
      _documents = await db.query('documents');
    }
    notifyListeners();
  }

  Future<void> _seedDocuments() async {
    final db = await _dbHelper.database;
    await db.insert('documents', {
      'title': 'Project Requirements.pdf',
      'type': 'PDF',
      'size': '2.5 MB',
      'folder_name': 'Requirements',
    });
    await db.insert('documents', {
      'title': 'Design Assets.zip',
      'type': 'ZIP',
      'size': '150 MB',
      'folder_name': 'Assets',
    });
    await db.insert('documents', {
      'title': 'Meeting Notes.docx',
      'type': 'DOCX',
      'size': '500 KB',
      'folder_name': 'Notes',
    });
  }

  Future<void> addDocument(Map<String, dynamic> document) async {
    final db = await _dbHelper.database;
    await db.insert('documents', document);
    await fetchDocuments();
  }
}
