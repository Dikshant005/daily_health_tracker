import 'package:flutter/material.dart';

IconData getActivityIcon(String type) {
  switch (type) {
    case 'Running':
      return Icons.directions_run;
    case 'Walking':
      return Icons.directions_walk;
    case 'Cycling':
      return Icons.directions_bike;
    case 'Swimming':
      return Icons.pool;
    case 'Yoga':
      return Icons.self_improvement;
    case 'Stretching':
      return Icons.accessibility_new;
    default:
      return Icons.fitness_center;
  }
}
