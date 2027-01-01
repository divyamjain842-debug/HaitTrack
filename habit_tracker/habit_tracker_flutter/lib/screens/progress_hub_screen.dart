// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../state/habit_app_controller.dart';
import '../theme/app_theme.dart';
import 'daily_progress_screen.dart';
import 'monthly_progress_screen.dart';
import 'statistics_reports_screen.dart';
import 'weekly_progress_screen.dart';

/// Hub inside the Progress tab unifying Daily, Weekly, Monthly, and Statistics screens.
class ProgressHubScreen extends StatelessWidget {
  final HabitAppController controller;

  const ProgressHubScreen({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Progress & Reports'),
          bottom: const TabBar(
            isScrollable: true,
            tabAlignment: TabAlignment.start,
            indicatorColor: AppTheme.primaryGreen,
            labelColor: AppTheme.primaryGreen,
            unselectedLabelColor: AppTheme.textSecondary,
            tabs: [
              Tab(text: 'Daily'),
              Tab(text: 'Weekly'),
              Tab(text: 'Monthly'),
              Tab(text: 'Statistics'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            DailyProgressScreen(controller: controller, embedded: true),
            WeeklyProgressScreen(controller: controller, embedded: true),
            MonthlyProgressScreen(controller: controller, embedded: true),
            StatisticsReportsScreen(controller: controller, embedded: true),
          ],
        ),
      ),
    );
  }
}
