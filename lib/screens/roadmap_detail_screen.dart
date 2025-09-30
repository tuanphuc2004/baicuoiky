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

          if (isStarted) {
            // comment: keep denominator in sync so percentage distributes evenly
            progressProvider.ensureTotalSteps(roadmap!.id, roadmap!.steps.length);
          }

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
                actions: [],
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
                            if (step.resources.isEmpty) {
                              context.read<ProgressProvider>().completeStep(roadmap!.id, step.id);
                            } else {
                              _openResourcesDialog(step);
                            }
                          },
                          onToggleComplete: null,
                        ),
                      );
                    },
                    childCount: roadmap!.steps.length,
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

  Future<void> _openResourcesDialog(RoadmapStep step) async {
    await showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: 600,
              maxHeight: 500,
              minWidth: 280,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                  child: Text(
                    'Tài nguyên cho: ${step.title}',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const Divider(height: 1),
                Expanded(
                  child: Consumer<ProgressProvider>(
                    builder: (context, progressProvider, _) {
                      final progress = progressProvider.getProgressForRoadmap(roadmap!.id);
                      final completed = progress?.stepProgress[step.id]?.completedResources ?? const <String>[];
                      return ListView.separated(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        itemCount: step.resources.length,
                        separatorBuilder: (_, __) => const Divider(height: 1),
                        itemBuilder: (context, index) {
                          final resource = step.resources[index];
                          final isDone = completed.contains(resource.id);
                          return ListTile(
                            leading: Icon(
                              isDone ? Icons.check_circle : Icons.radio_button_unchecked,
                              color: isDone ? Colors.green : Theme.of(context).colorScheme.onSurfaceVariant,
                              size: 20,
                            ),
                            title: Text(resource.title),
                            subtitle: Text(
                              resource.description,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            trailing: const Icon(Icons.open_in_new, size: 18),
                            onTap: () async {
                              await context.read<ProgressProvider>().completeResource(roadmap!.id, step.id, resource.id);
                              // comment: if all resources completed for this step, auto complete step
                              final after = context.read<ProgressProvider>().getProgressForRoadmap(roadmap!.id);
                              final stepProg = after?.stepProgress[step.id];
                              final totalRes = step.resources.length;
                              final doneRes = stepProg?.completedResources.length ?? 0;
                              if (totalRes > 0 && doneRes >= totalRes) {
                                await context.read<ProgressProvider>().completeStep(roadmap!.id, step.id);
                              }
                              await _openExternalUrl(resource.url);
                            },
                          );
                        },
                      );
                    },
                  ),
                ),
                Align(
                  alignment: Alignment.centerRight,
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: TextButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: const Text('Đóng'),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _openExternalUrl(String url) async {
    final uri = Uri.parse(url);
    try {
      final launched = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
      if (!launched) {
        // comment: fallback try without mode
        await launchUrl(uri);
      }
    } catch (e) {
      // comment: swallow error to avoid showing SnackBar per request
    }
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
