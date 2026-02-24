import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:daily_health_tracker/controllers/activity_log_controller.dart';
import 'package:daily_health_tracker/widgets/activity_log_card.dart';
import 'package:daily_health_tracker/widgets/fade_in_widget.dart';
import 'package:shimmer/shimmer.dart';

/// Activity logs screen with lazy loading (infinite scroll).
class ActivityLogsView extends StatelessWidget {
  const ActivityLogsView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ActivityLogController());
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Activity Logs'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: controller.refreshLogs,
            tooltip: 'Refresh',
          ),
        ],
      ),
      body: Obx(() {
        if (controller.logs.isEmpty && controller.isLoading.value) {
          return _buildShimmerList(theme);
        }

        if (controller.logs.isEmpty) {
          return const Center(child: Text('No activity logs found.'));
        }

        return NotificationListener<ScrollNotification>(
          onNotification: (scrollInfo) {
            if (scrollInfo.metrics.pixels >=
                    scrollInfo.metrics.maxScrollExtent - 200 &&
                !controller.isLoading.value &&
                controller.hasMore.value) {
              controller.fetchLogs();
            }
            return false;
          },
          child: RefreshIndicator(
            onRefresh: controller.refreshLogs,
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 8),
              itemCount:
                  controller.logs.length + (controller.hasMore.value ? 1 : 0),
              itemBuilder: (context, index) {
                if (index >= controller.logs.length) {
                  // Loading indicator at the bottom
                  return const Padding(
                    padding: EdgeInsets.all(16),
                    child: Center(child: CircularProgressIndicator()),
                  );
                }

                return FadeInWidget(
                  delay: Duration(milliseconds: (index % 10) * 50),
                  child: ActivityLogCard(log: controller.logs[index]),
                );
              },
            ),
          ),
        );
      }),
    );
  }

  /// Build a shimmer placeholder list while initial data is loading.
  Widget _buildShimmerList(ThemeData theme) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: 8,
      itemBuilder: (context, index) {
        return Shimmer.fromColors(
          baseColor: theme.colorScheme.surfaceContainerHighest,
          highlightColor: theme.colorScheme.surface,
          child: Card(
            child: ListTile(
              leading: const CircleAvatar(),
              title: Container(
                height: 14,
                width: 100,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              subtitle: Container(
                height: 10,
                width: 200,
                margin: const EdgeInsets.only(top: 8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
