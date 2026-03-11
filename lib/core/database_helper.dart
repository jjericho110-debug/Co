import 'dart:io';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:path/path.dart';
import '../models/user.dart';
import 'package:crypto/crypto.dart';
import 'dart:convert';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;

    if (Platform.isWindows || Platform.isLinux || Platform.isMacOS) {
      sqfliteFfiInit();
      databaseFactory = databaseFactoryFfi;
    }

    _database = await _initDB('humanos.db');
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
    const intType = 'INTEGER NOT NULL';

    await db.execute('''
CREATE TABLE users (
  id $idType,
  username $textType UNIQUE,
  passwordHash $textType,
  level $intType,
  stabilityPoints $intType
)
''');
  }

  String hashPassword(String password) {
    var bytes = utf8.encode(password);
    var digest = sha256.convert(bytes);
    return digest.toString();
  }

  Future<User> registerUser(String username, String password) async {
    final db = await instance.database;
    final user = User(
      username: username,
      passwordHash: hashPassword(password),
      level: 1,
      stabilityPoints: 0,
    );

    final id = await db.insert('users', user.toMap());
    return user.copyWith(id: id);
  }

  Future<User?> loginUser(String username, String password) async {
    final db = await instance.database;
    final hash = hashPassword(password);

    final maps = await db.query(
      'users',
      columns: ['id', 'username', 'passwordHash', 'level', 'stabilityPoints'],
      where: 'username = ? AND passwordHash = ?',
      whereArgs: [username, hash],
    );

    if (maps.isNotEmpty) {
      return User.fromMap(maps.first);
    } else {
      return null;
    }
  }

  Future<int> updateUser(User user) async {
    final db = await instance.database;
    return db.update(
      'users',
      user.toMap(),
      where: 'id = ?',
      whereArgs: [user.id],
    );
  }

  Future<bool> userExists(String username) async {
    final db = await instance.database;
    final maps = await db.query(
      'users',
      columns: ['id'],
      where: 'username = ?',
      whereArgs: [username],
    );
    return maps.isNotEmpty;
  }
}
