// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:habit_tracker_client/habit_tracker_client.dart';

import '../state/habit_app_controller.dart';
import 'habit_form_screen.dart';

/// 7. Edit Habit Screen.
class EditHabitScreen extends StatelessWidget {
  final HabitAppController controller;
  final HabitWithProgress item;
  final VoidCallback? onDeleted;

  const EditHabitScreen({
    super.key,
    required this.controller,
    required this.item,
    this.onDeleted,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Edit Habit')),
      body: HabitFormView(
        controller: controller,
        existingItem: item,
        onDeleted: onDeleted,
      ),
    );
  }
}
