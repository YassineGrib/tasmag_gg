import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('tasmag.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  Future _createDB(Database db, int version) async {
    const idType = 'INTEGER PRIMARY KEY AUTOINCREMENT';
    const textType = 'TEXT NOT NULL';
    const boolType = 'INTEGER NOT NULL';
    const integerType = 'INTEGER NOT NULL';

    // Users Table
    await db.execute('''
CREATE TABLE users ( 
  id $idType, 
  name $textType,
  passkey $textType,
  role $textType
  )
''');

    // Projects Table
    await db.execute('''
CREATE TABLE projects ( 
  id $idType, 
  title $textType,
  category $textType,
  progress $integerType,
  color $integerType,
  start_date $textType,
  end_date $textType
  )
''');

    // Tasks Table
    await db.execute('''
CREATE TABLE tasks ( 
  id $idType, 
  project_id $integerType,
  title $textType,
  description $textType,
  date $textType,
  is_completed $boolType,
  priority $textType,
  FOREIGN KEY (project_id) REFERENCES projects (id) ON DELETE CASCADE
  )
''');

    // Documents Table
    await db.execute('''
CREATE TABLE documents ( 
  id $idType, 
  title $textType,
  type $textType,
  size $textType,
  folder_name $textType
  )
''');
  }

  Future<void> close() async {
    final db = await instance.database;
    db.close();
  }
}
