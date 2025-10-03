import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/user_progress.dart';
import '../models/roadmap.dart';
import '../data/progress_dao.dart';

class ProgressProvider with ChangeNotifier {
  Map<String, UserProgress> _userProgress = {};
  String _currentUserId = 'guest';

  Map<String, UserProgress> get userProgress => _userProgress;
  String get currentUserId => _currentUserId;

  String get _prefsKey => 'user_progress_$_currentUserId';

  final ProgressDao _progressDao = ProgressDao();

  ProgressProvider() {
    _loadProgress();
  }

  Future<void> setCurrentUserId(String userId) async {
    if (userId.isEmpty) userId = 'guest';
    if (_currentUserId == userId) return;
    _currentUserId = userId;
    await _loadProgress();
    notifyListeners();
  }

  bool get _useDatabase => int.tryParse(_currentUserId) != null;

  Future<void> _loadProgress() async {
    if (_useDatabase) {
      try {
        final userIdInt = int.parse(_currentUserId);
        final rows = await _progressDao.getAllByUser(userIdInt);
        final Map<String, UserProgress> result = {};
        for (final row in rows) {
          final roadmapId = row['roadmap_id'] as String;
          final snapshot = row['snapshot_json'] as String?;
          if (snapshot != null && snapshot.isNotEmpty) {
            final jsonMap = json.decode(snapshot) as Map<String, dynamic>;
            result[roadmapId] = UserProgress.fromJson(jsonMap);
          } else {
            result[roadmapId] = UserProgress(
              userId: _currentUserId,
              roadmapId: roadmapId,
              stepProgress: {},
              startDate: DateTime.now(),
            );
          }
        }
        _userProgress = result;
      } catch (e) {
        debugPrint('Error loading progress from DB: $e');
        _userProgress = {};
      }
      notifyListeners();
      return;
    }

    try {
      final prefs = await SharedPreferences.getInstance();
      final progressJson = prefs.getString(_prefsKey);
      if (progressJson != null) {
        final Map<String, dynamic> progressMap = json.decode(progressJson);
        _userProgress = progressMap.map((key, value) => 
          MapEntry(key, UserProgress.fromJson(value)));
      } else {
        _userProgress = {};
      }
    } catch (e) {
      debugPrint('Error loading progress: $e');
      _userProgress = {};
    }
    notifyListeners();
  }

  Future<void> _saveProgress() async {
    if (_useDatabase) {
      try {
        final userIdInt = int.parse(_currentUserId);
        for (final entry in _userProgress.entries) {
          final roadmapId = entry.key;
          final progress = entry.value;
          await _progressDao.upsertProgress(
            userId: userIdInt,
            roadmapId: roadmapId,
            snapshotJson: json.encode(progress.toJson()),
            totalSteps: progress.totalSteps,
            completedSteps: progress.completedSteps.isNotEmpty
                ? progress.completedSteps.length
                : progress.stepProgress.values.where((sp) => sp.isCompleted).length,
            isPaused: progress.isPaused,
          );
        }
      } catch (e) {
        debugPrint('Error saving progress to DB: $e');
      }
      return;
    }

    try {
      final prefs = await SharedPreferences.getInstance();
      final progressJson = json.encode(_userProgress.map((key, value) => 
        MapEntry(key, value.toJson())));
      await prefs.setString(_prefsKey, progressJson);
    } catch (e) {
      debugPrint('Error saving progress: $e');
    }
  }

  Future<void> ensureTotalSteps(String roadmapId, int totalSteps) async {
    final progress = _userProgress[roadmapId];
    if (progress == null) return;
    if (totalSteps <= 0) return;
    if (progress.totalSteps == totalSteps) return;

    final updated = UserProgress(
      userId: progress.userId,
      roadmapId: progress.roadmapId,
      stepProgress: progress.stepProgress,
      startDate: progress.startDate,
      completedDate: progress.completedDate,
      totalHoursSpent: progress.totalHoursSpent,
      completedSteps: progress.completedSteps,
      bookmarkedResources: progress.bookmarkedResources,
      totalSteps: totalSteps,
      isPaused: progress.isPaused,
    );
    _userProgress[roadmapId] = updated;
    await _saveProgress();
    notifyListeners();
  }

  UserProgress? getProgressForRoadmap(String roadmapId) {
    return _userProgress[roadmapId];
  }

  Future<void> startRoadmap(String roadmapId, {Roadmap? roadmap}) async {
    if (_userProgress.containsKey(roadmapId)) {
      return; // Already started
    }

    final progress = UserProgress(
      userId: _currentUserId,
      roadmapId: roadmapId,
      stepProgress: {},
      startDate: DateTime.now(),
      totalSteps: roadmap?.steps.length ?? 0,
    );

    _userProgress[roadmapId] = progress;
    await _saveProgress();
    notifyListeners();
  }

  Future<void> togglePause(String roadmapId) async {
    final progress = _userProgress[roadmapId];
    if (progress == null) return;

    final updated = UserProgress(
      userId: progress.userId,
      roadmapId: progress.roadmapId,
      stepProgress: progress.stepProgress,
      startDate: progress.startDate,
      completedDate: progress.completedDate,
      totalHoursSpent: progress.totalHoursSpent,
      completedSteps: progress.completedSteps,
      bookmarkedResources: progress.bookmarkedResources,
      totalSteps: progress.totalSteps,
      isPaused: !progress.isPaused,
    );

    _userProgress[roadmapId] = updated;
    await _saveProgress();
    notifyListeners();
  }

  Future<void> completeStep(String roadmapId, String stepId) async {
    final progress = _userProgress[roadmapId];
    if (progress == null || progress.isPaused) return;

    final stepProgress = progress.stepProgress[stepId] ?? StepProgress(stepId: stepId);
    final updatedStepProgress = StepProgress(
      stepId: stepId,
      isCompleted: true,
      completedDate: DateTime.now(),
      hoursSpent: stepProgress.hoursSpent,
      notes: stepProgress.notes,
      rating: stepProgress.rating,
      completedResources: stepProgress.completedResources,
    );

    final updatedStepProgressMap = Map<String, StepProgress>.from(progress.stepProgress);
    updatedStepProgressMap[stepId] = updatedStepProgress;

    final updatedCompletedSteps = List<String>.from(progress.completedSteps);
    if (!updatedCompletedSteps.contains(stepId)) {
      updatedCompletedSteps.add(stepId);
    }

    final int totalSteps = progress.totalSteps;
    final int completedCount = updatedCompletedSteps.length;
    final int denominator = totalSteps > 0
        ? totalSteps
        : (updatedStepProgressMap.isNotEmpty ? updatedStepProgressMap.length : 0);
    final bool nowCompleted = denominator > 0 && completedCount >= denominator;

    final updatedProgress = UserProgress(
      userId: progress.userId,
      roadmapId: progress.roadmapId,
      stepProgress: updatedStepProgressMap,
      startDate: progress.startDate,
      completedDate: nowCompleted ? (progress.completedDate ?? DateTime.now()) : progress.completedDate,
      totalHoursSpent: progress.totalHoursSpent,
      completedSteps: updatedCompletedSteps,
      bookmarkedResources: progress.bookmarkedResources,
      totalSteps: progress.totalSteps,
      isPaused: progress.isPaused,
    );

    _userProgress[roadmapId] = updatedProgress;
    await _saveProgress();
    notifyListeners();
  }

  Future<void> updateStepProgress(String roadmapId, String stepId, {
    int? hoursSpent,
    String? notes,
    double? rating,
  }) async {
    final progress = _userProgress[roadmapId];
    if (progress == null) return;

    final currentStepProgress = progress.stepProgress[stepId] ?? StepProgress(stepId: stepId);
    final updatedStepProgress = StepProgress(
      stepId: stepId,
      isCompleted: currentStepProgress.isCompleted,
      completedDate: currentStepProgress.completedDate,
      hoursSpent: hoursSpent ?? currentStepProgress.hoursSpent,
      notes: notes ?? currentStepProgress.notes,
      rating: rating ?? currentStepProgress.rating,
      completedResources: currentStepProgress.completedResources,
    );

    final updatedStepProgressMap = Map<String, StepProgress>.from(progress.stepProgress);
    updatedStepProgressMap[stepId] = updatedStepProgress;

    final updatedProgress = UserProgress(
      userId: progress.userId,
      roadmapId: progress.roadmapId,
      stepProgress: updatedStepProgressMap,
      startDate: progress.startDate,
      completedDate: progress.completedDate,
      totalHoursSpent: progress.totalHoursSpent,
      completedSteps: progress.completedSteps,
      bookmarkedResources: progress.bookmarkedResources,
      totalSteps: progress.totalSteps,
      isPaused: progress.isPaused,
    );

    _userProgress[roadmapId] = updatedProgress;
    await _saveProgress();
    notifyListeners();
  }

  Future<void> bookmarkResource(String roadmapId, String resourceId) async {
    final progress = _userProgress[roadmapId];
    if (progress == null) return;

    final updatedBookmarks = List<String>.from(progress.bookmarkedResources);
    if (!updatedBookmarks.contains(resourceId)) {
      updatedBookmarks.add(resourceId);
    }

    final updatedProgress = UserProgress(
      userId: progress.userId,
      roadmapId: progress.roadmapId,
      stepProgress: progress.stepProgress,
      startDate: progress.startDate,
      completedDate: progress.completedDate,
      totalHoursSpent: progress.totalHoursSpent,
      completedSteps: progress.completedSteps,
      bookmarkedResources: updatedBookmarks,
    );

    _userProgress[roadmapId] = updatedProgress;
    await _saveProgress();
    notifyListeners();
  }

  Future<void> completeResource(String roadmapId, String stepId, String resourceId) async {
    final progress = _userProgress[roadmapId];
    if (progress == null) return;

    final stepProgress = progress.stepProgress[stepId] ?? StepProgress(stepId: stepId);
    final updatedCompletedResources = List<String>.from(stepProgress.completedResources);
    if (!updatedCompletedResources.contains(resourceId)) {
      updatedCompletedResources.add(resourceId);
    }

    final updatedStepProgress = StepProgress(
      stepId: stepId,
      isCompleted: stepProgress.isCompleted,
      completedDate: stepProgress.completedDate,
      hoursSpent: stepProgress.hoursSpent,
      notes: stepProgress.notes,
      rating: stepProgress.rating,
      completedResources: updatedCompletedResources,
    );

    final updatedStepProgressMap = Map<String, StepProgress>.from(progress.stepProgress);
    updatedStepProgressMap[stepId] = updatedStepProgress;

    final updatedProgress = UserProgress(
      userId: progress.userId,
      roadmapId: progress.roadmapId,
      stepProgress: updatedStepProgressMap,
      startDate: progress.startDate,
      completedDate: progress.completedDate,
      totalHoursSpent: progress.totalHoursSpent,
      completedSteps: progress.completedSteps,
      bookmarkedResources: progress.bookmarkedResources,
    );

    _userProgress[roadmapId] = updatedProgress;
    await _saveProgress();
    notifyListeners();
  }

  List<UserProgress> getInProgressRoadmaps() {
    return _userProgress.values.where((progress) => !progress.isCompleted).toList();
  }

  List<UserProgress> getCompletedRoadmaps() {
    return _userProgress.values.where((progress) => progress.isCompleted).toList();
  }

  double getOverallProgress() {
    if (_userProgress.isEmpty) return 0.0;

    int totalCompletedSteps = 0;
    int totalStepsAll = 0;

    for (final progress in _userProgress.values) {
      final int denominator = progress.totalSteps > 0
          ? progress.totalSteps
          : (progress.stepProgress.isNotEmpty ? progress.stepProgress.length : 0);
      if (denominator == 0) continue;

      final int completedCount = progress.completedSteps.isNotEmpty
          ? progress.completedSteps.length
          : progress.stepProgress.values.where((sp) => sp.isCompleted).length;

      totalCompletedSteps += completedCount;
      totalStepsAll += denominator;
    }

    if (totalStepsAll == 0) return 0.0;
    return totalCompletedSteps / totalStepsAll;
  }
}



