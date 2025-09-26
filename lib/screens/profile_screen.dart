import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/progress_provider.dart';
import '../providers/auth_provider.dart';
import '../widgets/progress_chart.dart';
import '../widgets/roadmap_progress_card.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _isDarkMode = false;

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cá nhân'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          if (auth.isAuthenticated)
            TextButton.icon(
              onPressed: () async {
                await context.read<AuthProvider>().logout();
                if (!mounted) return;
                Navigator.of(context).pushNamedAndRemoveUntil('/', (route) => false);
              },
              icon: const Icon(Icons.logout, color: Colors.white),
              label: const Text('Đăng xuất', style: TextStyle(color: Colors.white)),
            ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              _showSettingsDialog(context);
            },
          ),
        ],
      ),
      body: Consumer<ProgressProvider>(
        builder: (context, progressProvider, child) {
          final inProgressRoadmaps = progressProvider.getInProgressRoadmaps();
          final completedRoadmaps = progressProvider.getCompletedRoadmaps();
          final overallProgress = progressProvider.getOverallProgress();

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Profile header
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      children: [
                        // Avatar
                        CircleAvatar(
                          radius: 40,
                          backgroundColor: Theme.of(context).colorScheme.primary,
                          child: Text(
                            (auth.currentUser?.name.isNotEmpty == true ? auth.currentUser!.name[0] : 'U').toUpperCase(),
                            style: TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        
                        // User info
                        Text(
                          auth.currentUser?.name ?? 'Khách',
                          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          auth.currentUser?.email ?? 'Hãy đăng ký/đăng nhập để đồng bộ tiến độ',
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Theme.of(context).colorScheme.onSurface,
                          ),
                        ),
                        const SizedBox(height: 16),
                        
                        // Stats
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            _buildStatColumn(
                              context,
                              'Lộ trình',
                              '${inProgressRoadmaps.length + completedRoadmaps.length}',
                              Icons.map,
                            ),
                            _buildStatColumn(
                              context,
                              'Hoàn thành',
                              '${completedRoadmaps.length}',
                              Icons.check_circle,
                            ),
                            _buildStatColumn(
                              context,
                              'Đang học',
                              '${inProgressRoadmaps.length}',
                              Icons.play_circle,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // Overall progress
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
                              'Tổng quan tiến độ',
                              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        LinearProgressIndicator(
                          value: overallProgress,
                          backgroundColor: Theme.of(context).colorScheme.surfaceVariant,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            Theme.of(context).colorScheme.primary,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '${(overallProgress * 100).toInt()}% Hoàn thành',
                          style: Theme.of(context).textTheme.labelMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // Progress chart
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Biểu đồ tiến độ',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 16),
                        ProgressChart(
                          inProgressCount: inProgressRoadmaps.length,
                          completedCount: completedRoadmaps.length,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // In Progress Roadmaps
                if (inProgressRoadmaps.isNotEmpty) ...[
                  Text(
                    'Đang học',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  ...inProgressRoadmaps.map((progress) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 8.0),
                      child: RoadmapProgressCard(
                        progress: progress,
                        onTap: () {
                          // Navigate to roadmap detail
                        },
                      ),
                    );
                  }).toList(),
                  const SizedBox(height: 20),
                ],

                // Completed Roadmaps
                if (completedRoadmaps.isNotEmpty) ...[
                  Text(
                    'Đã hoàn thành',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  ...completedRoadmaps.map((progress) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 8.0),
                      child: RoadmapProgressCard(
                        progress: progress,
                        onTap: () {
                          // Navigate to roadmap detail
                        },
                      ),
                    );
                  }).toList(),
                  const SizedBox(height: 20),
                ],

                // Achievements section
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.emoji_events,
                              color: Colors.amber,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'Thành tựu',
                              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        _buildAchievement(
                          context,
                          'Bước khởi đầu',
                          'Đã bắt đầu lộ trình đầu tiên',
                          Icons.play_circle_outline,
                          completedRoadmaps.isNotEmpty || inProgressRoadmaps.isNotEmpty,
                        ),
                        _buildAchievement(
                          context,
                          'Người học chăm chỉ',
                          'Hoàn thành 3 lộ trình',
                          Icons.school,
                          completedRoadmaps.length >= 3,
                        ),
                        _buildAchievement(
                          context,
                          'Chuyên gia',
                          'Hoàn thành 10 lộ trình',
                          Icons.star,
                          completedRoadmaps.length >= 10,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // Settings section
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Cài đặt',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 16),
                        ListTile(
                          leading: const Icon(Icons.dark_mode),
                          title: const Text('Chế độ tối'),
                          trailing: Switch(
                            value: _isDarkMode,
                            onChanged: (value) {
                              setState(() {
                                _isDarkMode = value;
                              });
                            },
                          ),
                        ),
                        ListTile(
                          leading: const Icon(Icons.notifications),
                          title: const Text('Thông báo'),
                          trailing: Switch(
                            value: true,
                            onChanged: (value) {
                              // Handle notification toggle
                            },
                          ),
                        ),
                        ListTile(
                          leading: const Icon(Icons.help),
                          title: const Text('Trợ giúp & Hỗ trợ'),
                          trailing: const Icon(Icons.arrow_forward_ios),
                          onTap: () {
                            // Show help dialog
                          },
                        ),
                        ListTile(
                          leading: const Icon(Icons.info),
                          title: const Text('Giới thiệu'),
                          trailing: const Icon(Icons.arrow_forward_ios),
                          onTap: () {
                            _showAboutDialog(context);
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildStatColumn(BuildContext context, String label, String value, IconData icon) {
    return Column(
      children: [
        Icon(
          icon,
          color: Theme.of(context).colorScheme.primary,
          size: 24,
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
      ],
    );
  }

  Widget _buildAchievement(BuildContext context, String title, String description, IconData icon, bool isUnlocked) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: isUnlocked 
                  ? Colors.amber.withOpacity(0.1)
                  : Colors.grey.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              icon,
              color: isUnlocked ? Colors.amber : Colors.grey,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: isUnlocked ? null : Colors.grey,
                  ),
                ),
                Text(
                  description,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: isUnlocked 
                        ? Theme.of(context).colorScheme.onSurfaceVariant
                        : Colors.grey,
                  ),
                ),
              ],
            ),
          ),
          if (isUnlocked)
            Icon(
              Icons.check_circle,
              color: Colors.green,
              size: 20,
            ),
        ],
      ),
    );
  }

  void _showSettingsDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Settings'),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: Icon(Icons.dark_mode),
              title: Text('Dark Mode'),
              trailing: Switch(value: false, onChanged: null),
            ),
            ListTile(
              leading: Icon(Icons.notifications),
              title: Text('Notifications'),
              trailing: Switch(value: true, onChanged: null),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _showAboutDialog(BuildContext context) {
    showAboutDialog(
      context: context,
      applicationName: 'Roadmap App',
      applicationVersion: '1.0.0',
      applicationIcon: const Icon(Icons.map, size: 48),
      children: [
        const Text('A Flutter app inspired by roadmap.sh for learning paths.'),
        const SizedBox(height: 16),
        const Text('Built with Flutter and ❤️'),
      ],
    );
  }
}


