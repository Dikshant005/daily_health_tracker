import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:daily_health_tracker/controllers/timer_controller.dart';

class CountdownTimerWidget extends StatelessWidget {
  const CountdownTimerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<TimerController>();
    final theme = Theme.of(context);

    return Obx(() {
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              SizedBox(
                width: 100,
                height: 100,
                child: CircularProgressIndicator(
                  value: controller.progress,
                  strokeWidth: 8,
                  backgroundColor: theme.colorScheme.surfaceContainerHighest,
                  valueColor: AlwaysStoppedAnimation<Color>(
                    controller.remainingSeconds.value < 60
                        ? Colors.red
                        : theme.colorScheme.primary,
                  ),
                ),
              ),
              Text(
                controller.formattedTime,
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  fontFeatures: [const FontFeature.tabularFigures()],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton.filled(
                onPressed: controller.isRunning.value
                    ? controller.pauseTimer
                    : controller.startTimer,
                icon: Icon(
                  controller.isRunning.value ? Icons.pause : Icons.play_arrow,
                ),
              ),
              const SizedBox(width: 8),
              IconButton.outlined(
                onPressed: controller.resetTimer,
                icon: const Icon(Icons.refresh),
              ),
            ],
          ),
        ],
      );
    });
  }
}
