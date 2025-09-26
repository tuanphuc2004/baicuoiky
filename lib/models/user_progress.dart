class UserProgress {
  final String userId;
  final String roadmapId;
  final Map<String, StepProgress> stepProgress;
  final DateTime startDate;
  final DateTime? completedDate;
  final int totalHoursSpent;
  final List<String> completedSteps;
  final List<String> bookmarkedResources;

  UserProgress({
    required this.userId,
    required this.roadmapId,
    required this.stepProgress,
    required this.startDate,
    this.completedDate,
    this.totalHoursSpent = 0,
    this.completedSteps = const [],
    this.bookmarkedResources = const [],
  });

  factory UserProgress.fromJson(Map<String, dynamic> json) {
    return UserProgress(
      userId: json['userId'],
      roadmapId: json['roadmapId'],
      stepProgress: (json['stepProgress'] as Map<String, dynamic>)
          .map((key, value) => MapEntry(key, StepProgress.fromJson(value))),
      startDate: DateTime.parse(json['startDate']),
      completedDate: json['completedDate'] != null 
          ? DateTime.parse(json['completedDate']) 
          : null,
      totalHoursSpent: json['totalHoursSpent'] ?? 0,
      completedSteps: List<String>.from(json['completedSteps'] ?? []),
      bookmarkedResources: List<String>.from(json['bookmarkedResources'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'roadmapId': roadmapId,
      'stepProgress': stepProgress.map((key, value) => MapEntry(key, value.toJson())),
      'startDate': startDate.toIso8601String(),
      'completedDate': completedDate?.toIso8601String(),
      'totalHoursSpent': totalHoursSpent,
      'completedSteps': completedSteps,
      'bookmarkedResources': bookmarkedResources,
    };
  }

  double get completionPercentage {
    if (stepProgress.isEmpty) return 0.0;
    final completedCount = stepProgress.values.where((progress) => progress.isCompleted).length;
    return completedCount / stepProgress.length;
  }

  bool get isCompleted => completedDate != null;
}

class StepProgress {
  final String stepId;
  final bool isCompleted;
  final DateTime? completedDate;
  final int hoursSpent;
  final String notes;
  final double rating;
  final List<String> completedResources;

  StepProgress({
    required this.stepId,
    this.isCompleted = false,
    this.completedDate,
    this.hoursSpent = 0,
    this.notes = '',
    this.rating = 0.0,
    this.completedResources = const [],
  });

  factory StepProgress.fromJson(Map<String, dynamic> json) {
    return StepProgress(
      stepId: json['stepId'],
      isCompleted: json['isCompleted'] ?? false,
      completedDate: json['completedDate'] != null 
          ? DateTime.parse(json['completedDate']) 
          : null,
      hoursSpent: json['hoursSpent'] ?? 0,
      notes: json['notes'] ?? '',
      rating: json['rating']?.toDouble() ?? 0.0,
      completedResources: List<String>.from(json['completedResources'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'stepId': stepId,
      'isCompleted': isCompleted,
      'completedDate': completedDate?.toIso8601String(),
      'hoursSpent': hoursSpent,
      'notes': notes,
      'rating': rating,
      'completedResources': completedResources,
    };
  }
}



