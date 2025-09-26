import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/user_progress.dart';
import '../models/roadmap.dart';

class ProgressProvider with ChangeNotifier {
  Map<String, UserProgress> _userProgress = {};
  String _currentUserId = 'default_user';

  Map<String, UserProgress> get userProgress => _userProgress;
  String get currentUserId => _currentUserId;

  ProgressProvider() {
    _loadProgress();
  }

  Future<void> _loadProgress() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final progressJson = prefs.getString('user_progress');
      if (progressJson != null) {
        final Map<String, dynamic> progressMap = json.decode(progressJson);
        _userProgress = progressMap.map((key, value) => 
          MapEntry(key, UserProgress.fromJson(value)));
      }
    } catch (e) {
      debugPrint('Error loading progress: $e');
    }
    notifyListeners();
  }

  Future<void> _saveProgress() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final progressJson = json.encode(_userProgress.map((key, value) => 
        MapEntry(key, value.toJson())));
      await prefs.setString('user_progress', progressJson);
    } catch (e) {
      debugPrint('Error saving progress: $e');
    }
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

    final updatedProgress = UserProgress(
      userId: progress.userId,
      roadmapId: progress.roadmapId,
      stepProgress: updatedStepProgressMap,
      startDate: progress.startDate,
      completedDate: progress.completedDate,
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
    final totalProgress = _userProgress.values.fold(0.0, (sum, progress) => sum + progress.completionPercentage);
    return totalProgress / _userProgress.length;
  }
}



