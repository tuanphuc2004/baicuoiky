import 'dart:async';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart' as p;

class AppDatabase {
  AppDatabase._internal();
  static final AppDatabase instance = AppDatabase._internal();

  Database? _db;

  Future<Database> get database async {
    // comment: open or return existing database instance
    if (_db != null) return _db!;
    _db = await _open();
    return _db!;
  }

  Future<Database> _open() async {
    // comment: compute database path and open with migrations
    final dbPath = await getDatabasesPath();
    final path = p.join(dbPath, 'roadmap_app.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await _createSchema(db);
      },
      onUpgrade: (db, oldVersion, newVersion) async {
        // comment: handle future migrations here
      },
    );
  }

  Future<void> _createSchema(Database db) async {
    // comment: users table stores app accounts
    await db.execute('''
      CREATE TABLE users (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        email TEXT NOT NULL UNIQUE,
        name TEXT NOT NULL,
        password TEXT NOT NULL,
        phone TEXT
      );
    ''');

    // comment: user_progress table stores per-user progress per roadmap
    await db.execute('''
      CREATE TABLE user_progress (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        user_id INTEGER NOT NULL,
        roadmap_id TEXT NOT NULL,
        step_progress TEXT,
        start_date INTEGER,
        completed_date INTEGER,
        total_hours_spent REAL DEFAULT 0,
        completed_steps INTEGER DEFAULT 0,
        bookmarked_resources TEXT,
        total_steps INTEGER DEFAULT 0,
        is_paused INTEGER DEFAULT 0,
        snapshot_json TEXT,
        UNIQUE(user_id, roadmap_id),
        FOREIGN KEY(user_id) REFERENCES users(id) ON DELETE CASCADE
      );
    ''');

    // comment: optional seed of a demo user for first run
    await db.insert('users', {
      'email': 'test123@gmail.com',
      'name': 'Test User',
      'password': 'admin123',
      'phone': '0123456789',
    }, conflictAlgorithm: ConflictAlgorithm.ignore);
  }
} 