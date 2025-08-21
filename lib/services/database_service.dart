import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:hive_flutter/hive_flutter.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/user_model.dart';

class DatabaseService {
  static final DatabaseService instance = DatabaseService._init();

  // Mobile only
  static Database? _database;

  // Web only
  late final Box _box;

  DatabaseService._init() {
    if (kIsWeb) {
      // Web: Hive box
      _box = Hive.box('users');
    }
  }

  /// MOBILE: Get sqflite database
  Future<Database> get database async {
    if (kIsWeb) {
      throw Exception("sqflite not supported on web");
    }

    if (_database != null) return _database!;
    _database = await _initDB('users.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE users (
        id TEXT PRIMARY KEY,
        username TEXT UNIQUE,
        password TEXT
      )
    ''');
  }

  /// CREATE USER
  Future<User> createUser(User user) async {
    if (kIsWeb) {
      // WEB: Hive
      await _box.put(user.id, user.toMap());
      return user;
    } else {
      // MOBILE: sqflite
      final db = await database;
      await db.insert('users', user.toMap());
      return user;
    }
  }

  /// GET USER BY USERNAME
  Future<User?> getUser(String username) async {
    if (kIsWeb) {
      // WEB: Hive
      final userMap = _box.toMap().values.firstWhere(
            (u) => (u as Map)['username'] == username,
        orElse: () => null,
      );

      if (userMap != null) {
        return User.fromMap(Map<String, dynamic>.from(userMap));
      } else {
        return null;
      }
    } else {
      // MOBILE: sqflite
      final db = await database;
      final maps = await db.query(
        'users',
        where: 'username = ?',
        whereArgs: [username],
      );
      if (maps.isNotEmpty) {
        return User.fromMap(maps.first);
      } else {
        return null;
      }
    }
  }

  /// CLOSE DATABASE
  Future close() async {
    if (!kIsWeb) {
      final db = await database;
      db.close();
    }
  }
}
