import '../../../core/database/database_helper.dart';

class AuthService {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;

  Future<int> registerUser(String name, String passkey) async {
    final db = await _dbHelper.database;
    final data = {
      'name': name,
      'passkey': passkey,
      'role': 'User', // Default role
    };
    return await db.insert('users', data);
  }

  Future<Map<String, dynamic>?> loginUser(String passkey) async {
    final db = await _dbHelper.database;
    final result = await db.query(
      'users',
      where: 'passkey = ?',
      whereArgs: [passkey],
      limit: 1,
    );

    if (result.isNotEmpty) {
      return result.first;
    }
    return null;
  }

  Future<bool> hasUser() async {
    final db = await _dbHelper.database;
    final result = await db.query('users', limit: 1);
    return result.isNotEmpty;
  }
}
