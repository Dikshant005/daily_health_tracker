import 'package:flutter/material.dart';
import 'package:daily_health_tracker/models/activity_log_model.dart';
import 'package:daily_health_tracker/utils/app_theme.dart';
import 'package:daily_health_tracker/utils/helpers.dart';

class ActivityLogCard extends StatelessWidget {
  final ActivityLogModel log;

  const ActivityLogCard({super.key, required this.log});

  @override
  Widget build(BuildContext context) {
    final color = AppColors.activityColors[log.activityType] ??
        AppColors.primary;
    final theme = Theme.of(context);

    return Card(
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color.withValues(alpha: 0.15),
          child: Icon(getActivityIcon(log.activityType), color: color),
        ),
        title: Text(
          log.activityType,
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(
          log.title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: theme.textTheme.bodySmall,
        ),
        trailing: Text(
          log.date,
          style: theme.textTheme.labelSmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}
