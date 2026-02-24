import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:daily_health_tracker/models/activity_log_model.dart';

class ApiService {
  static const String _baseUrl = 'https://jsonplaceholder.typicode.com';

  static const Map<String, String> _headers = {
    'Accept': 'application/json',
    'Content-Type': 'application/json',
    'User-Agent': 'DailyHealthTracker/1.0',
  };

  Future<List<ActivityLogModel>> fetchActivityLogs({
    int page = 1,
    int limit = 10,
  }) async {
    final start = (page - 1) * limit;
    final url = Uri.parse('$_baseUrl/posts?_start=$start&_limit=$limit');

    debugPrint('[ApiService] Fetching: $url');

    try {
      final response = await http.get(url, headers: _headers).timeout(
        const Duration(seconds: 15),
      );

      debugPrint('[ApiService] Status: ${response.statusCode}, Body length: ${response.body.length}');

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        debugPrint('[ApiService] Parsed ${data.length} items');
        return data.map((json) => ActivityLogModel.fromJson(json)).toList();
      } else {
        debugPrint('[ApiService] API returned ${response.statusCode}, falling back to mock data');
        return _generateMockLogs(page: page, limit: limit);
      }
    } catch (e) {
      debugPrint('[ApiService] Error: $e — using mock data fallback');
      return _generateMockLogs(page: page, limit: limit);
    }
  }

  List<ActivityLogModel> _generateMockLogs({required int page, required int limit}) {
    final start = (page - 1) * limit;
    if (start >= 100) return []; 

    final titles = [
      'Morning jog around the park',
      'Evening walk with friends',
      'Cycling to the grocery store',
      'Swimming session at the pool',
      'Yoga class at the studio',
      'Stretching routine before bed',
      'Running on the treadmill',
      'Walking the dog in the neighborhood',
      'Mountain biking on the trail',
      'Lap swimming for cardio',
    ];

    final bodies = [
      'Completed a 30-minute session with moderate intensity.',
      'Great workout today! Felt energized throughout.',
      'Took it easy today but still stayed active.',
      'Pushed hard and set a new personal best.',
      'Relaxing session focused on flexibility and breathing.',
    ];

    final end = (start + limit).clamp(0, 100);
    return List.generate(end - start, (i) {
      final id = start + i + 1;
      return ActivityLogModel.fromJson({
        'id': id,
        'userId': (id % 10) + 1,
        'title': titles[id % titles.length],
        'body': bodies[id % bodies.length],
      });
    });
  }
}
