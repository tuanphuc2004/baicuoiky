class Roadmap {
  final String id;
  final String title;
  final String description;
  final String category;
  final String difficulty;
  final int estimatedHours;
  final String imageUrl;
  final List<RoadmapStep> steps;
  final List<String> prerequisites;
  final List<String> tags;

  Roadmap({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.difficulty,
    required this.estimatedHours,
    required this.imageUrl,
    required this.steps,
    required this.prerequisites,
    required this.tags,
  });

  factory Roadmap.fromJson(Map<String, dynamic> json) {
    return Roadmap(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      category: json['category'],
      difficulty: json['difficulty'],
      estimatedHours: json['estimatedHours'],
      imageUrl: json['imageUrl'],
      steps: (json['steps'] as List)
          .map((step) => RoadmapStep.fromJson(step))
          .toList(),
      prerequisites: List<String>.from(json['prerequisites']),
      tags: List<String>.from(json['tags']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'category': category,
      'difficulty': difficulty,
      'estimatedHours': estimatedHours,
      'imageUrl': imageUrl,
      'steps': steps.map((step) => step.toJson()).toList(),
      'prerequisites': prerequisites,
      'tags': tags,
    };
  }
}

class RoadmapStep {
  final String id;
  final String title;
  final String description;
  final String type; // 'concept', 'practice', 'project'
  final int estimatedHours;
  final List<Resource> resources;
  final List<String> skills;
  final bool isOptional;

  RoadmapStep({
    required this.id,
    required this.title,
    required this.description,
    required this.type,
    required this.estimatedHours,
    required this.resources,
    required this.skills,
    this.isOptional = false,
  });

  factory RoadmapStep.fromJson(Map<String, dynamic> json) {
    return RoadmapStep(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      type: json['type'],
      estimatedHours: json['estimatedHours'],
      resources: (json['resources'] as List)
          .map((resource) => Resource.fromJson(resource))
          .toList(),
      skills: List<String>.from(json['skills']),
      isOptional: json['isOptional'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'type': type,
      'estimatedHours': estimatedHours,
      'resources': resources.map((resource) => resource.toJson()).toList(),
      'skills': skills,
      'isOptional': isOptional,
    };
  }
}

class Resource {
  final String id;
  final String title;
  final String url;
  final String type; // 'article', 'video', 'course', 'book', 'tool'
  final String description;
  final bool isFree;
  final double rating;

  Resource({
    required this.id,
    required this.title,
    required this.url,
    required this.type,
    required this.description,
    this.isFree = true,
    this.rating = 0.0,
  });

  factory Resource.fromJson(Map<String, dynamic> json) {
    return Resource(
      id: json['id'],
      title: json['title'],
      url: json['url'],
      type: json['type'],
      description: json['description'],
      isFree: json['isFree'] ?? true,
      rating: json['rating']?.toDouble() ?? 0.0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'url': url,
      'type': type,
      'description': description,
      'isFree': isFree,
      'rating': rating,
    };
  }
}



