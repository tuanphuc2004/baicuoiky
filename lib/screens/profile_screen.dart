import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import '../providers/progress_provider.dart';
import '../providers/auth_provider.dart';
import '../providers/theme_provider.dart';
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
    final themeProvider = context.watch<ThemeProvider>();
    _isDarkMode = themeProvider.themeMode == ThemeMode.dark;
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: const [
            Icon(Icons.person),
            SizedBox(width: 8),
            Text('Cá nhân'),
          ],
        ),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await context.read<AuthProvider>().logout();
              if (!mounted) return;
              Navigator.of(context).maybePop();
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
                        GestureDetector(
                          onTap: auth.isAuthenticated ? () => _pickAndSetAvatar(context) : null,
                          child: CircleAvatar(
                            radius: 40,
                            backgroundColor: Theme.of(context).colorScheme.primary,
                            foregroundImage: (auth.currentUser?.avatarPath != null && auth.currentUser!.avatarPath!.isNotEmpty)
                                ? FileImage(File(auth.currentUser!.avatarPath!))
                                : null,
                            child: (auth.currentUser?.avatarPath == null || auth.currentUser!.avatarPath!.isEmpty)
                                ? Text(
                                    (auth.currentUser?.name.isNotEmpty == true ? auth.currentUser!.name[0] : 'U').toUpperCase(),
                                    style: TextStyle(
                                      fontSize: 32,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  )
                                : null,
                          ),
                        ),
                        const SizedBox(height: 16),
                        
                        // User info
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Expanded(
                              child: Column(
                                children: [
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Flexible(
                                        child: Text(
                                          auth.currentUser?.name ?? 'Khách',
                                          overflow: TextOverflow.ellipsis,
                                          textAlign: TextAlign.center,
                                          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                      if (auth.isAuthenticated) ...[
                                        IconButton(
                                          icon: const Icon(Icons.edit, size: 18),
                                          padding: EdgeInsets.zero,
                                          constraints: const BoxConstraints(minWidth: 24, minHeight: 24),
                                          visualDensity: const VisualDensity(horizontal: -4, vertical: -4),
                                          splashRadius: 16,
                                          onPressed: () => _showEditProfileDialog(context),
                                          tooltip: 'Chỉnh sửa thông tin',
                                        ),
                                      ],
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    auth.currentUser?.email ?? 'Hãy đăng ký/đăng nhập để đồng bộ tiến độ',
                                    textAlign: TextAlign.center,
                                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                      color: Theme.of(context).colorScheme.onSurface,
                                    ),
                                  ),
                                  if (auth.currentUser?.phone != null) ...[
                                    const SizedBox(height: 4),
                                    Text(
                                      auth.currentUser!.phone!,
                                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                        color: Theme.of(context).colorScheme.onSurface,
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                            ),
                          ],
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
                              context.read<ThemeProvider>().setDarkMode(value);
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
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.dark_mode),
              title: const Text('Dark Mode'),
              trailing: Switch(
                value: context.read<ThemeProvider>().themeMode == ThemeMode.dark,
                onChanged: (v) {
                  context.read<ThemeProvider>().setDarkMode(v);
                },
              ),
            ),
           if (context.read<AuthProvider>().isAuthenticated)
             ListTile(
               leading: const Icon(Icons.logout),
               title: const Text('Đăng xuất'),
               onTap: () async {
                 await context.read<AuthProvider>().logout();
                 if (!mounted) return;
                 Navigator.pop(context);
                 // comment: optionally reopen settings or show a brief confirmation if needed
               },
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
      applicationName: 'Ứng Dụng Học Tập',
      applicationVersion: '1.0.0',
      applicationIcon: const Icon(Icons.school, size: 48),
      children: [
        const Text('Ứng dụng học tập miễn phí, dành cho người mới bắt đầu'),
        const SizedBox(height: 16),
        const Text('Nhóm 2 - DNTU'),
      ],
    );
  }

  void _showEditProfileDialog(BuildContext context) {
    final auth = context.read<AuthProvider>();
    final nameController = TextEditingController(text: auth.currentUser?.name ?? '');
    final emailController = TextEditingController(text: auth.currentUser?.email ?? '');
    final phoneController = TextEditingController(text: auth.currentUser?.phone ?? '');
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Chỉnh sửa thông tin'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: 'Tên',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: emailController,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 16),
              TextField(
                controller: phoneController,
                decoration: const InputDecoration(
                  labelText: 'Số điện thoại',
                  border: OutlineInputBorder(),
                  hintText: 'Nhập số điện thoại (tùy chọn)',
                ),
                keyboardType: TextInputType.phone,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Hủy'),
          ),
          Consumer<AuthProvider>(
            builder: (context, authProvider, child) {
              return ElevatedButton(
                onPressed: authProvider.isLoading ? null : () async {
                  final result = await authProvider.updateProfile(
                    name: nameController.text.trim(),
                    email: emailController.text.trim(),
                    phone: phoneController.text.trim().isEmpty ? null : phoneController.text.trim(),
                  );
                  
                  if (!mounted) return;
                  
                  if (result == null) {
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Cập nhật thông tin thành công!')),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(result)),
                    );
                  }
                },
                child: authProvider.isLoading 
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Text('Lưu'),
              );
            },
          ),
        ],
      ),
    );
  }

  Future<void> _pickAndSetAvatar(BuildContext context) async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery, maxWidth: 512, maxHeight: 512, imageQuality: 85);
    if (picked == null) return;

    final appDir = await getApplicationDocumentsDirectory();
    final avatarsDir = Directory(p.join(appDir.path, 'avatars'));
    if (!await avatarsDir.exists()) {
      await avatarsDir.create(recursive: true);
    }
    final fileName = 'avatar_${DateTime.now().millisecondsSinceEpoch}${p.extension(picked.path)}';
    final savedPath = p.join(avatarsDir.path, fileName);
    await File(picked.path).copy(savedPath);

    if (!mounted) return;
    await context.read<AuthProvider>().updateAvatarPath(savedPath);
  }
}


