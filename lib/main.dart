import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:daily_health_tracker/controllers/auth_controller.dart';
import 'package:daily_health_tracker/controllers/timer_controller.dart';
import 'package:daily_health_tracker/controllers/theme_controller.dart';
import 'package:daily_health_tracker/routes/app_routes.dart';
import 'package:daily_health_tracker/routes/app_pages.dart';
import 'package:daily_health_tracker/utils/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  _initControllers();
  runApp(const DailyHealthTrackerApp());
}

void _initControllers() {
  Get.put(ThemeController(), permanent: true);
  Get.put(AuthController(), permanent: true);
  Get.put(TimerController(), permanent: true);
}

class DailyHealthTrackerApp extends StatelessWidget {
  const DailyHealthTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeController = Get.find<ThemeController>();

    return Obx(() => GetMaterialApp(
          title: 'Daily Health Tracker',
          debugShowCheckedModeBanner: false,
          theme: lightTheme,
          darkTheme: darkTheme,
          themeMode: themeController.themeMode,
          initialRoute: AppRoutes.login,
          getPages: AppPages.pages,
        ));
  }
}
