import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:daily_health_tracker/models/activity_log_model.dart';
import 'package:daily_health_tracker/services/api_service.dart';

class ActivityLogController extends GetxController {
  final ApiService _apiService = ApiService();

  final RxList<ActivityLogModel> logs = <ActivityLogModel>[].obs;
  final RxBool isLoading = false.obs;
  final RxBool hasMore = true.obs;

  int _currentPage = 1;
  static const int _pageSize = 10;

  @override
  void onInit() {
    super.onInit();
    fetchLogs();
  }

  Future<void> fetchLogs() async {
    if (isLoading.value || !hasMore.value) return;

    isLoading.value = true;
    try {
      final newLogs = await _apiService.fetchActivityLogs(
        page: _currentPage,
        limit: _pageSize,
      );

      if (newLogs.isEmpty) {
        hasMore.value = false;
      } else {
        logs.addAll(newLogs);
        _currentPage++;
        if (logs.length >= 100) hasMore.value = false;
      }
    } catch (e) {
      debugPrint('[ActivityLogController] Fetch error: $e');
      Get.snackbar(
        'Error',
        'Failed to fetch activity logs: $e',
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 5),
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> refreshLogs() async {
    _currentPage = 1;
    hasMore.value = true;
    logs.clear();
    await fetchLogs();
  }
}
