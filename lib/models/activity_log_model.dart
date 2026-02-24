class ActivityLogModel {
  final int id;
  final String title;
  final String body;
  final String activityType;
  final String date;

  ActivityLogModel({
    required this.id,
    required this.title,
    required this.body,
    required this.activityType,
    required this.date,
  });

  factory ActivityLogModel.fromJson(Map<String, dynamic> json) {
    final types = ['Running', 'Walking', 'Cycling', 'Swimming', 'Yoga', 'Stretching'];
    final index = (json['id'] as int) % types.length;

    return ActivityLogModel(
      id: json['id'] as int,
      title: json['title'] as String,
      body: json['body'] as String,
      activityType: types[index],
      date: _mockDate(json['id'] as int),
    );
  }

  static String _mockDate(int id) {
    final now = DateTime.now();
    final date = now.subtract(Duration(days: id % 30));
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }
}
