import 'package:get/get.dart';
import 'package:daily_health_tracker/models/step_data_model.dart';

class GraphController extends GetxController {
  final RxList<StepDataModel> weeklySteps = <StepDataModel>[].obs;
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadStepData();
  }

  void loadStepData() {
    isLoading.value = true;
    Future.delayed(const Duration(milliseconds: 500), () {
      weeklySteps.assignAll(StepDataModel.mockWeekData());
      isLoading.value = false;
    });
  }

  double get maxSteps {
    if (weeklySteps.isEmpty) return 12000;
    return weeklySteps
            .map((e) => e.steps)
            .reduce((a, b) => a > b ? a : b)
            .toDouble() *
        1.2;
  }
}
