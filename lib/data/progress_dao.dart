import 'dart:convert';
import 'package:sqflite/sqflite.dart';
import 'app_database.dart';

class ProgressDao {
  Future<Database> get _db async => AppDatabase.instance.database;

  Future<Map<String, dynamic>?> getProgressRow(int userId, String roadmapId) async {
    final db = await _db;
    final rows = await db.query(
      'user_progress',
      where: 'user_id = ? AND roadmap_id = ?',
      whereArgs: [userId, roadmapId],
      limit: 1,
    );
    if (rows.isEmpty) return null;
    return rows.first;
  }

  Future<List<Map<String, dynamic>>> getAllByUser(int userId) async {
    final db = await _db;
    return db.query('user_progress', where: 'user_id = ?', whereArgs: [userId]);
  }

  Future<void> upsertProgress({
    required int userId,
    required String roadmapId,
    Map<String, int>? stepProgress,
    DateTime? startDate,
    DateTime? completedDate,
    double totalHoursSpent = 0,
    int completedSteps = 0,
    List<String>? bookmarkedResources,
    int totalSteps = 0,
    bool isPaused = false,
    String? snapshotJson,
  }) async {
    final db = await _db;
    final data = {
      'user_id': userId,
      'roadmap_id': roadmapId,
      'step_progress': stepProgress == null ? null : json.encode(stepProgress),
      'start_date': startDate?.millisecondsSinceEpoch,
      'completed_date': completedDate?.millisecondsSinceEpoch,
      'total_hours_spent': totalHoursSpent,
      'completed_steps': completedSteps,
      'bookmarked_resources': bookmarkedResources == null ? null : json.encode(bookmarkedResources),
      'total_steps': totalSteps,
      'is_paused': isPaused ? 1 : 0,
      'snapshot_json': snapshotJson,
    };

    await db.insert(
      'user_progress',
      data,
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> updateStepProgress({
    required int userId,
    required String roadmapId,
    required Map<String, int> stepProgress,
    required int completedSteps,
    required int totalSteps,
  }) async {
    final db = await _db;
    await db.update(
      'user_progress',
      {
        'step_progress': json.encode(stepProgress),
        'completed_steps': completedSteps,
        'total_steps': totalSteps,
      },
      where: 'user_id = ? AND roadmap_id = ?',
      whereArgs: [userId, roadmapId],
    );
  }

  Future<void> deleteByUser(int userId) async {
    final db = await _db;
    await db.delete('user_progress', where: 'user_id = ?', whereArgs: [userId]);
  }

  Future<void> deleteByUserAndRoadmap(int userId, String roadmapId) async {
    final db = await _db;
    await db.delete('user_progress', where: 'user_id = ? AND roadmap_id = ?', whereArgs: [userId, roadmapId]);
  }
} 