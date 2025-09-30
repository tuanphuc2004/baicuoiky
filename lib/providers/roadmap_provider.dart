import 'package:flutter/foundation.dart';
import '../models/roadmap.dart';
import '../data/sample_data.dart';

class RoadmapProvider with ChangeNotifier {
  List<Roadmap> _roadmaps = [];
  List<Roadmap> _filteredRoadmaps = [];
  String _selectedCategory = 'Tất cả';
  String _selectedDifficulty = 'Tất cả';
  String _searchQuery = '';

  List<Roadmap> get roadmaps => _roadmaps;
  List<Roadmap> get filteredRoadmaps => _filteredRoadmaps;
  String get selectedCategory => _selectedCategory;
  String get selectedDifficulty => _selectedDifficulty;
  String get searchQuery => _searchQuery;

  List<String> get categories {
    final categories = _roadmaps.map((roadmap) => roadmap.category).toSet().toList();
    categories.sort();
    return ['Tất cả', ...categories];
  }

  List<String> get difficulties {
    return ['Tất cả', 'Mới bắt đầu', 'Trung cấp', 'Nâng cao'];
  }

  RoadmapProvider() {
    _loadRoadmaps();
  }

  void _loadRoadmaps() {
    _roadmaps = SampleData.getSampleRoadmaps();
    _filteredRoadmaps = _roadmaps;
    notifyListeners();
  }

  void setCategory(String category) {
    _selectedCategory = category;
    _applyFilters();
    notifyListeners();
  }

  void setDifficulty(String difficulty) {
    _selectedDifficulty = difficulty;
    _applyFilters();
    notifyListeners();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    _applyFilters();
    notifyListeners();
  }

  void _applyFilters() {
    print('Applying filters:');
    print('  Category: $_selectedCategory');
    print('  Difficulty: $_selectedDifficulty');
    print('  Search: "$_searchQuery"');
    print('  Total roadmaps: ${_roadmaps.length}');
    
    String _mapDifficultyViToEn(String vi) {
      switch (vi) {
        case 'Mới bắt đầu':
          return 'Beginner';
        case 'Trung cấp':
          return 'Intermediate';
        case 'Nâng cao':
          return 'Advanced';
        case 'Tất cả':
        default:
          return 'All';
      }
    }

    _filteredRoadmaps = _roadmaps.where((roadmap) {
      bool passesCategory = true;
      bool passesDifficulty = true;
      bool passesSearch = true;

      // Category filter
      if (_selectedCategory != 'Tất cả') {
        passesCategory = roadmap.category == _selectedCategory;
        if (!passesCategory) {
          print('  Filtered out by category: ${roadmap.title} (${roadmap.category})');
        }
      }

      // Difficulty filter
      final selectedDifficultyEn = _mapDifficultyViToEn(_selectedDifficulty);
      if (selectedDifficultyEn != 'All') {
        passesDifficulty = roadmap.difficulty == selectedDifficultyEn;
        if (!passesDifficulty) {
          print('  Filtered out by difficulty: ${roadmap.title} (${roadmap.difficulty})');
        }
      }

      // Search filter
      if (_searchQuery.isNotEmpty) {
        final query = _searchQuery.toLowerCase();
        passesSearch = roadmap.title.toLowerCase().contains(query) ||
                       roadmap.description.toLowerCase().contains(query) ||
                       roadmap.tags.any((tag) => tag.toLowerCase().contains(query));
        if (!passesSearch) {
          print('  Filtered out by search: ${roadmap.title}');
        }
      }

      return passesCategory && passesDifficulty && passesSearch;
    }).toList();
    
    print('  Filtered roadmaps: ${_filteredRoadmaps.length}');
    print('  Remaining roadmaps: ${_filteredRoadmaps.map((r) => r.title).join(', ')}');
  }

  Roadmap? getRoadmapById(String id) {
    try {
      return _roadmaps.firstWhere((roadmap) => roadmap.id == id);
    } catch (e) {
      return null;
    }
  }

  List<Roadmap> getRoadmapsByCategory(String category) {
    return _roadmaps.where((roadmap) => roadmap.category == category).toList();
  }

  List<Roadmap> getPopularRoadmaps() {
    // Sort by estimated hours (shorter roadmaps are more popular)
    final sortedRoadmaps = List<Roadmap>.from(_roadmaps);
    sortedRoadmaps.sort((a, b) => a.estimatedHours.compareTo(b.estimatedHours));
    return sortedRoadmaps.take(6).toList();
  }

  List<Roadmap> getRecommendedRoadmaps() {
    // Recommend beginner roadmaps
    return _roadmaps.where((roadmap) => roadmap.difficulty == 'Beginner').take(4).toList();
  }
}



