import 'dart:async';
import 'package:get/get.dart';

class TimerController extends GetxController {
  static const int defaultMinutes = 10;

  final RxInt remainingSeconds = (defaultMinutes * 60).obs;
  final RxBool isRunning = false.obs;
  Timer? _timer;

  String get formattedTime {
    final minutes = (remainingSeconds.value ~/ 60).toString().padLeft(2, '0');
    final seconds = (remainingSeconds.value % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  double get progress =>
      remainingSeconds.value / (defaultMinutes * 60);

  void startTimer() {
    if (isRunning.value) return;
    isRunning.value = true;
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (remainingSeconds.value > 0) {
        remainingSeconds.value--;
      } else {
        pauseTimer();
        Get.snackbar(
          'Time\'s Up!',
          'Your next activity reminder has ended.',
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    });
  }

  void pauseTimer() {
    _timer?.cancel();
    isRunning.value = false;
  }

  void resetTimer() {
    pauseTimer();
    remainingSeconds.value = defaultMinutes * 60;
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }
}
