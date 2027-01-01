// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../state/habit_app_controller.dart';
import 'habit_form_screen.dart';

/// 6. Create Habit Screen.
class CreateHabitScreen extends StatelessWidget {
  final HabitAppController controller;

  const CreateHabitScreen({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create Habit')),
      body: HabitFormView(controller: controller),
    );
  }
}
