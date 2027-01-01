// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import 'client.dart';
import 'screens/splash_screen.dart';
import 'services/reminder_notification_service.dart';
import 'state/habit_app_controller.dart';
import 'theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  await ReminderNotificationService.instance.initialize();
  runApp(HabitTrackApp(controller: HabitAppController()));
}

class HabitTrackApp extends StatelessWidget {
  final HabitAppController controller;

  const HabitTrackApp({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'HabitTrack',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.buildLightTheme(),
      home: SplashScreen(controller: controller),
    );
  }
}
