import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:daily_health_tracker/controllers/auth_controller.dart';
import 'package:daily_health_tracker/controllers/timer_controller.dart';
import 'package:daily_health_tracker/controllers/theme_controller.dart';
import 'package:daily_health_tracker/routes/app_routes.dart';
import 'package:daily_health_tracker/widgets/fade_in_widget.dart';
import 'package:daily_health_tracker/widgets/scale_button.dart';
import 'package:daily_health_tracker/widgets/countdown_timer_widget.dart';

/// Main dashboard showing user profile and navigation cards.
class DashboardView extends StatelessWidget {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    final authController = Get.find<AuthController>();
    final themeController = Get.find<ThemeController>();
    // Ensure timer controller exists
    if (!Get.isRegistered<TimerController>()) {
      Get.put(TimerController());
    }
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        actions: [
          Obx(() => IconButton(
                icon: Icon(
                  themeController.isDarkMode.value
                      ? Icons.light_mode
                      : Icons.dark_mode,
                ),
                onPressed: themeController.toggleTheme,
                tooltip: 'Toggle theme',
              )),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: authController.signOut,
            tooltip: 'Sign out',
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- User Profile Card ---
            FadeInWidget(
              child: Obx(() {
                final user = authController.user.value;
                return Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 30,
                          backgroundImage: user?.photoUrl != null
                              ? CachedNetworkImageProvider(user!.photoUrl!)
                              : null,
                          child: user?.photoUrl == null
                              ? const Icon(Icons.person, size: 30)
                              : null,
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                user?.displayName ?? 'Guest User',
                                style: theme.textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                user?.email ?? 'guest@example.com',
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: theme.colorScheme.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),
            ),

            const SizedBox(height: 16),

            // --- Timer Section ---
            FadeInWidget(
              delay: const Duration(milliseconds: 150),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      Text(
                        'Next Activity Reminder',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 16),
                      const CountdownTimerWidget(),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),

            // --- Navigation Cards ---
            Text(
              'Quick Access',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),

            Row(
              children: [
                Expanded(
                  child: FadeInWidget(
                    delay: const Duration(milliseconds: 300),
                    child: _DashboardNavCard(
                      title: 'Steps Graph',
                      subtitle: '7-day overview',
                      icon: Icons.bar_chart,
                      color: theme.colorScheme.primary,
                      onTap: () => Get.toNamed(AppRoutes.graph),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: FadeInWidget(
                    delay: const Duration(milliseconds: 450),
                    child: _DashboardNavCard(
                      title: 'Activity Logs',
                      subtitle: 'All activities',
                      icon: Icons.format_list_bulleted,
                      color: theme.colorScheme.tertiary,
                      onTap: () => Get.toNamed(AppRoutes.activityLogs),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 8),

            Row(
              children: [
                Expanded(
                  child: FadeInWidget(
                    delay: const Duration(milliseconds: 600),
                    child: _DashboardNavCard(
                      title: 'Timer',
                      subtitle: 'Activity timer',
                      icon: Icons.timer,
                      color: theme.colorScheme.secondary,
                      onTap: () => Get.toNamed(AppRoutes.timer),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: FadeInWidget(
                    delay: const Duration(milliseconds: 750),
                    child: _DashboardNavCard(
                      title: 'Profile',
                      subtitle: 'Your info',
                      icon: Icons.person,
                      color: theme.colorScheme.error,
                      onTap: () {
                        Get.snackbar(
                          'Profile',
                          'Logged in as ${authController.user.value?.email ?? "guest"}',
                          snackPosition: SnackPosition.BOTTOM,
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// A navigation card for the dashboard grid.
class _DashboardNavCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _DashboardNavCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ScaleButton(
      onPressed: onTap,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: color, size: 28),
              ),
              const SizedBox(height: 12),
              Text(
                title,
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
