class StepDataModel {
  final String day;
  final int steps;

  StepDataModel({required this.day, required this.steps});

  static List<StepDataModel> mockWeekData() {
    final now = DateTime.now();
    final days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    final mockSteps = [4520, 7830, 6200, 9100, 5400, 11200, 8750];

    return List.generate(7, (index) {
      final date = now.subtract(Duration(days: 6 - index));
      return StepDataModel(
        day: days[date.weekday - 1],
        steps: mockSteps[index],
      );
    });
  }
}
