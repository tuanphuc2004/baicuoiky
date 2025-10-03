import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/roadmap_provider.dart';
import '../providers/progress_provider.dart';
import '../widgets/roadmap_card.dart';
import '../widgets/search_bar.dart';
import '../widgets/filter_chips.dart';
import '../widgets/progress_summary.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: const [
            Icon(Icons.school),
            SizedBox(width: 8),
            Text('Khóa Học Lập Trình'),
          ],
        ),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Consumer2<RoadmapProvider, ProgressProvider>(
        builder: (context, roadmapProvider, progressProvider, child) {
          return CustomScrollView(
            slivers: [
              // Search and Filter Section
              SliverToBoxAdapter(
                child: Container(
                  color: Theme.of(context).colorScheme.primary,
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: CustomSearchBar(
                          controller: _searchController,
                          onChanged: (value) {
                            roadmapProvider.setSearchQuery(value);
                          },
                        ),
                      ),
                      FilterChips(
                        categories: roadmapProvider.categories,
                        difficulties: roadmapProvider.difficulties,
                        selectedCategory: roadmapProvider.selectedCategory,
                        selectedDifficulty: roadmapProvider.selectedDifficulty,
                        onCategoryChanged: roadmapProvider.setCategory,
                        onDifficultyChanged: roadmapProvider.setDifficulty,
                      ),
                    ],
                  ),
                ),
              ),

              // All Roadmaps Section - Moved to top
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Tất cả khóa học (${roadmapProvider.filteredRoadmaps.length})',
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      if (roadmapProvider.searchQuery.isNotEmpty || 
                          roadmapProvider.selectedCategory != 'All' || 
                          roadmapProvider.selectedDifficulty != 'All')
                        TextButton(
                          onPressed: () {
                            roadmapProvider.setSearchQuery('');
                            roadmapProvider.setCategory('All');
                            roadmapProvider.setDifficulty('All');
                            _searchController.clear();
                          },
                          child: const Text('Xóa bộ lọc'),
                        ),
                    ],
                  ),
                ),
              ),

              // Show message if no results
              if (roadmapProvider.filteredRoadmaps.isEmpty)
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.all(32.0),
                    child: Column(
                      children: [
                        Icon(
                          Icons.search_off,
                          size: 64,
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Không tìm thấy khóa học',
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: Theme.of(context).colorScheme.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Hãy thay đổi tìm kiếm hoặc bộ lọc',
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Theme.of(context).colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

              // All Roadmaps List
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final filteredRoadmaps = roadmapProvider.filteredRoadmaps;
                      if (index >= filteredRoadmaps.length) return null;
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12.0),
                        child: RoadmapCard(
                          roadmap: filteredRoadmaps[index],
                          onTap: () {
                            Navigator.pushNamed(
                              context,
                              '/roadmap-detail',
                              arguments: filteredRoadmaps[index],
                            );
                          },
                        ),
                      );
                    },
                    childCount: roadmapProvider.filteredRoadmaps.length,
                  ),
                ),
              ),

              // Debug Section (temporary)
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Card(
                    color: Colors.blue.withOpacity(0.1),
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Debug Info:',
                            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text('Search: "${roadmapProvider.searchQuery}"'),
                          Text('Category: ${roadmapProvider.selectedCategory}'),
                          Text('Difficulty: ${roadmapProvider.selectedDifficulty}'),
                          Text('Total roadmaps: ${roadmapProvider.roadmaps.length}'),
                          Text('Filtered roadmaps: ${roadmapProvider.filteredRoadmaps.length}'),
                        ],
                      ),
                    ),
                  ),
                ),
              ),

              // Progress Summary Section
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: ProgressSummary(
                    overallProgress: progressProvider.getOverallProgress(),
                    inProgressRoadmaps: progressProvider.getInProgressRoadmaps(),
                    completedRoadmaps: progressProvider.getCompletedRoadmaps(),
                  ),
                ),
              ),

              // Popular Roadmaps Section
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Phổ biến',
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          // Show all roadmaps
                        },
                        child: const Text('Xem tất cả'),
                      ),
                    ],
                  ),
                ),
              ),

              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final popularRoadmaps = roadmapProvider.getPopularRoadmaps();
                      if (index >= popularRoadmaps.length) return null;
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12.0),
                        child: RoadmapCard(
                          roadmap: popularRoadmaps[index],
                          onTap: () {
                            Navigator.pushNamed(
                              context,
                              '/roadmap-detail',
                              arguments: popularRoadmaps[index],
                            );
                          },
                        ),
                      );
                    },
                    childCount: roadmapProvider.getPopularRoadmaps().length,
                  ),
                ),
              ),

              // Recommended Roadmaps Section
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Gợi ý cho bạn',
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final recommendedRoadmaps = roadmapProvider.getRecommendedRoadmaps();
                      if (index >= recommendedRoadmaps.length) return null;
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12.0),
                        child: RoadmapCard(
                          roadmap: recommendedRoadmaps[index],
                          onTap: () {
                            Navigator.pushNamed(
                              context,
                              '/roadmap-detail',
                              arguments: recommendedRoadmaps[index],
                            );
                          },
                        ),
                      );
                    },
                    childCount: roadmapProvider.getRecommendedRoadmaps().length,
                  ),
                ),
              ),

              // Bottom padding
              const SliverToBoxAdapter(
                child: SizedBox(height: 20),
              ),
            ],
          );
        },
      ),
    );
  }
}



