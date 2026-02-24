import 'package:flutter_test/flutter_test.dart';
import 'package:daily_health_tracker/models/step_data_model.dart';
import 'package:daily_health_tracker/models/activity_log_model.dart';

void main() {
  group('StepDataModel', () {
    test('mockWeekData returns 7 entries', () {
      final data = StepDataModel.mockWeekData();
      expect(data.length, 7);
    });

    test('mockWeekData entries have valid step counts', () {
      final data = StepDataModel.mockWeekData();
      for (final entry in data) {
        expect(entry.steps, greaterThan(0));
        expect(entry.day.isNotEmpty, true);
      }
    });
  });

  group('ActivityLogModel', () {
    test('fromJson parses correctly', () {
      final json = {
        'id': 1,
        'userId': 1,
        'title': 'Test title',
        'body': 'Test body',
      };
      final model = ActivityLogModel.fromJson(json);
      expect(model.id, 1);
      expect(model.title, 'Test title');
      expect(model.body, 'Test body');
      expect(model.activityType.isNotEmpty, true);
      expect(model.date.isNotEmpty, true);
    });

    test('activity types cycle through items', () {
      for (int id = 0; id < 12; id++) {
        final json = {
          'id': id,
          'userId': 1,
          'title': 'Title $id',
          'body': 'Body $id',
        };
        final model = ActivityLogModel.fromJson(json);
        expect(
          ['Running', 'Walking', 'Cycling', 'Swimming', 'Yoga', 'Stretching']
              .contains(model.activityType),
          true,
        );
      }
    });
  });
}
