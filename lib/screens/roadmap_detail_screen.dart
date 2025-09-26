import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/roadmap.dart';
import '../providers/progress_provider.dart';
import '../widgets/step_card.dart';
import '../widgets/resource_card.dart';

class RoadmapDetailScreen extends StatefulWidget {
  const RoadmapDetailScreen({super.key});

  @override
  State<RoadmapDetailScreen> createState() => _RoadmapDetailScreenState();
}

class _RoadmapDetailScreenState extends State<RoadmapDetailScreen> {
  Roadmap? roadmap;
  bool _showResources = false;
  RoadmapStep? _selectedStep;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    roadmap = ModalRoute.of(context)?.settings.arguments as Roadmap?;
  }

  @override
  Widget build(BuildContext context) {
    if (roadmap == null) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Chi tiết lộ trình'),
        ),
        body: const Center(
          child: Text('Không tìm thấy lộ trình'),
        ),
      );
    }

    return Scaffold(
      body: Consumer<ProgressProvider>(
        builder: (context, progressProvider, child) {
          final progress = progressProvider.getProgressForRoadmap(roadmap!.id);
          final isStarted = progress != null;
          final completionPercentage = progress?.completionPercentage ?? 0.0;

          return CustomScrollView(
            slivers: [
              // App Bar with image
              SliverAppBar(
                expandedHeight: 200,
                pinned: true,
                flexibleSpace: FlexibleSpaceBar(
                  title: Text(
                    roadmap!.title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  background: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Theme.of(context).colorScheme.primary,
                          Theme.of(context).colorScheme.secondary,
                        ],
                      ),
                    ),
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        // Background pattern
                        Positioned(
                          top: -50,
                          right: -50,
                          child: Container(
                            width: 200,
                            height: 200,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white.withOpacity(0.1),
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: -30,
                          left: -30,
                          child: Container(
                            width: 150,
                            height: 150,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white.withOpacity(0.05),
                            ),
                          ),
                        ),
                        // Title overlay
                        Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                Colors.black.withOpacity(0.3),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                actions: [
                  IconButton(
                    icon: const Icon(Icons.share),
                    onPressed: () {
                      // Share functionality
                    },
                  ),
                ],
              ),

              // Content
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Description
                      Text(
                        roadmap!.description,
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                      const SizedBox(height: 16),

                      // Tags
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: roadmap!.tags.map((tag) {
                          return Chip(
                            label: Text(tag),
                            backgroundColor: Theme.of(context).colorScheme.primaryContainer,
                            side: BorderSide.none,
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 16),

                      // Progress section (if started)
                      if (isStarted) ...[
                        Card(
                          child: Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Icon(
                                      Icons.trending_up,
                                      color: Theme.of(context).colorScheme.primary,
                                    ),
                                    const SizedBox(width: 8),
                                    Text(
                                      'Tiến độ của bạn',
                                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 12),
                                LinearProgressIndicator(
                                  value: completionPercentage,
                                  backgroundColor: Theme.of(context).colorScheme.surfaceVariant,
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                    Theme.of(context).colorScheme.primary,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  '${(completionPercentage * 100).toInt()}% Hoàn thành',
                                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                      ],

                      // Roadmap info
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Thông tin lộ trình',
                                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 12),
                              _buildInfoRow(
                                context,
                                Icons.category,
                                'Danh mục',
                                roadmap!.category,
                              ),
                              _buildInfoRow(
                                context,
                                Icons.speed,
                                'Độ khó',
                                roadmap!.difficulty,
                              ),
                              _buildInfoRow(
                                context,
                                Icons.access_time,
                                'Thời gian ước tính',
                                '${roadmap!.estimatedHours} giờ',
                              ),
                              _buildInfoRow(
                                context,
                                Icons.list_alt,
                                'Bước học',
                                '${roadmap!.steps.length} bước',
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Prerequisites
                      if (roadmap!.prerequisites.isNotEmpty) ...[
                        Card(
                          child: Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Icon(
                                      Icons.checklist,
                                      color: Theme.of(context).colorScheme.primary,
                                    ),
                                    const SizedBox(width: 8),
                                    Text(
                                      'Yêu cầu tiên quyết',
                                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                ...roadmap!.prerequisites.map((prerequisite) {
                                  return Padding(
                                    padding: const EdgeInsets.only(bottom: 4.0),
                                    child: Row(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        const Text('• '),
                                        Expanded(
                                          child: Text(prerequisite),
                                        ),
                                      ],
                                    ),
                                  );
                                }).toList(),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                      ],

                      // Action buttons
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: () {
                                if (isStarted) {
                                  context.read<ProgressProvider>().togglePause(roadmap!.id);
                                } else {
                                  progressProvider.startRoadmap(roadmap!.id, roadmap: roadmap!);
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text('Đã bắt đầu lộ trình!'),
                                    ),
                                  );
                                }
                              },
                              icon: Icon(!isStarted
                                  ? Icons.play_circle_outline
                                  : ((progress?.isPaused ?? false)
                                      ? Icons.play_arrow
                                      : Icons.pause_circle_filled)),
                              label: Text(!isStarted
                                  ? 'Bắt đầu lộ trình'
                                  : ((progress?.isPaused ?? false) ? 'Tiếp tục' : 'Tạm dừng')),
                            ),
                          ),
                          const SizedBox(width: 12),
                          OutlinedButton.icon(
                            onPressed: isStarted
                                ? () {
                                    setState(() {
                                      _showResources = !_showResources;
                                    });
                                  }
                                : null,
                            icon: Icon(_showResources ? Icons.list : Icons.link),
                            label: Text(_showResources ? 'Ẩn tài nguyên' : 'Hiển thị tài nguyên'),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),

                      // Steps
                      if (isStarted) ...[
                        Text(
                          'Các bước học',
                          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),
                      ] else ...[
                        Card(
                          child: Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Row(
                              children: [
                                Icon(Icons.info_outline, color: Theme.of(context).colorScheme.primary),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    'Nhấn “Bắt đầu lộ trình” để xem và theo dõi các bước học.',
                                    style: Theme.of(context).textTheme.bodyMedium,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                      ],

                    ],
                  ),
                ),
              ),

              // Steps list
              if (isStarted && !(progress?.isPaused ?? false))
                SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final step = roadmap!.steps[index];
                      final stepProgress = progress?.stepProgress[step.id];
                      final isCompleted = stepProgress?.isCompleted ?? false;

                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 6.0),
                        child: StepCard(
                          step: step,
                          isCompleted: isCompleted,
                          onTap: () {
                            setState(() {
                              _selectedStep = step;
                              _showResources = true;
                            });
                          },
                          onToggleComplete: () {
                            if (isCompleted) {
                              // Mark as incomplete
                            } else {
                              progressProvider.completeStep(roadmap!.id, step.id);
                            }
                          },
                        ),
                      );
                    },
                    childCount: roadmap!.steps.length,
                  ),
                ),

              // Resources section (if showing)
              if (_showResources && _selectedStep != null)
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Tài nguyên cho: ${_selectedStep!.title}',
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        ..._selectedStep!.resources.map((resource) {
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 8.0),
                            child: ResourceCard(
                              resource: resource,
                              onTap: () async {
                                final uri = Uri.parse(resource.url);
                                if (await canLaunchUrl(uri)) {
                                  await launchUrl(uri);
                                }
                              },
                            ),
                          );
                        }).toList(),
                      ],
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

  Widget _buildInfoRow(BuildContext context, IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        children: [
          Icon(
            icon,
            size: 20,
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
          const SizedBox(width: 12),
          Text(
            '$label: ',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w500,
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
        ],
      ),
    );
  }
}
