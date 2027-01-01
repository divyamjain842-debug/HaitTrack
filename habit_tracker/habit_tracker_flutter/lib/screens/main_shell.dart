// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../state/habit_app_controller.dart';
import 'dashboard_screen.dart';
import 'habit_calendar_screen.dart';
import 'my_habits_screen.dart';
import 'profile_settings_screen.dart';
import 'progress_hub_screen.dart';

/// Main bottom-navigation shell connecting Dashboard, Habits, Progress, Calendar, and Profile.
class MainShell extends StatefulWidget {
  final HabitAppController controller;

  const MainShell({super.key, required this.controller});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      DashboardScreen(
        controller: widget.controller,
        onNavigateTab: (index) => setState(() => _selectedIndex = index),
      ),
      MyHabitsScreen(controller: widget.controller),
      ProgressHubScreen(controller: widget.controller),
      HabitCalendarScreen(controller: widget.controller),
      ProfileSettingsScreen(controller: widget.controller),
    ];

    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: pages,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() => _selectedIndex = index);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.dashboard_outlined),
            selectedIcon: Icon(Icons.dashboard_rounded),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.checklist_rounded),
            selectedIcon: Icon(Icons.checklist_rtl_rounded),
            label: 'Habits',
          ),
          NavigationDestination(
            icon: Icon(Icons.insights_outlined),
            selectedIcon: Icon(Icons.insights_rounded),
            label: 'Progress',
          ),
          NavigationDestination(
            icon: Icon(Icons.calendar_month_outlined),
            selectedIcon: Icon(Icons.calendar_month_rounded),
            label: 'Calendar',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline_rounded),
            selectedIcon: Icon(Icons.person_rounded),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
