import 'package:get/get.dart';
import 'package:daily_health_tracker/routes/app_routes.dart';
import 'package:daily_health_tracker/views/login_view.dart';
import 'package:daily_health_tracker/views/dashboard_view.dart';
import 'package:daily_health_tracker/views/graph_view.dart';
import 'package:daily_health_tracker/views/activity_logs_view.dart';
import 'package:daily_health_tracker/views/timer_view.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.login,
      page: () => const LoginView(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: AppRoutes.dashboard,
      page: () => const DashboardView(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: AppRoutes.graph,
      page: () => const GraphView(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: AppRoutes.activityLogs,
      page: () => const ActivityLogsView(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: AppRoutes.timer,
      page: () => const TimerView(),
      transition: Transition.rightToLeft,
    ),
  ];
}
