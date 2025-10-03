import 'package:sqflite/sqflite.dart';
import 'app_database.dart';

class DbUser {
  final int id;
  final String email;
  final String name;
  final String password;
  final String? phone;

  DbUser({required this.id, required this.email, required this.name, required this.password, this.phone});

  Map<String, Object?> toMap() {
    return {
      'id': id,
      'email': email,
      'name': name,
      'password': password,
      'phone': phone,
    };
  }

  static DbUser fromMap(Map<String, Object?> map) {
    return DbUser(
      id: map['id'] as int,
      email: map['email'] as String,
      name: map['name'] as String,
      password: map['password'] as String,
      phone: map['phone'] as String?,
    );
  }
}

class UserDao {
  Future<Database> get _db async => AppDatabase.instance.database;

  Future<DbUser?> findByEmail(String email) async {
    // comment: find user by email
    final db = await _db;
    final rows = await db.query('users', where: 'email = ?', whereArgs: [email], limit: 1);
    if (rows.isEmpty) return null;
    return DbUser.fromMap(rows.first);
  }

  Future<DbUser?> createUser({required String email, required String name, required String password, String? phone}) async {
    // comment: create new user, return created row
    final db = await _db;
    final id = await db.insert('users', {
      'email': email,
      'name': name,
      'password': password,
      'phone': phone,
    }, conflictAlgorithm: ConflictAlgorithm.abort);
    final rows = await db.query('users', where: 'id = ?', whereArgs: [id], limit: 1);
    if (rows.isEmpty) return null;
    return DbUser.fromMap(rows.first);
  }

  Future<DbUser?> verifyLogin({required String email, required String password}) async {
    // comment: verify email/password and return user if matched
    final db = await _db;
    final rows = await db.query('users', where: 'email = ? AND password = ?', whereArgs: [email, password], limit: 1);
    if (rows.isEmpty) return null;
    return DbUser.fromMap(rows.first);
  }

  Future<DbUser?> updateUser({required int id, String? name, String? email, String? phone}) async {
    // comment: update user information
    final db = await _db;
    final Map<String, dynamic> updateData = {};
    if (name != null) updateData['name'] = name;
    if (email != null) updateData['email'] = email;
    if (phone != null) updateData['phone'] = phone;
    
    if (updateData.isEmpty) return null;
    
    await db.update('users', updateData, where: 'id = ?', whereArgs: [id]);
    final rows = await db.query('users', where: 'id = ?', whereArgs: [id], limit: 1);
    if (rows.isEmpty) return null;
    return DbUser.fromMap(rows.first);
  }
} 