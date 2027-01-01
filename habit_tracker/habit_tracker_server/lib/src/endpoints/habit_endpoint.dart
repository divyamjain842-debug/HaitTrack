import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/auth_helper.dart';
import '../services/habit_analytics_helper.dart';
import '../services/habit_schedule_service.dart';
import '../services/habit_validation.dart';

/// Authenticated endpoint for full CRUD and statistics on user habits.
class HabitEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Creates a new habit (and optional reminder) for the authenticated user.
  Future<Habit> createHabit(
    Session session, {
    required String name,
    String? description,
    required String category,
    required String frequencyType,
    List<int>? selectedWeekdays,
    int weeklyTargetCount = 1,
    int targetCount = 1,
    String? unitLabel,
    required String startDate,
    required String colorHex,
    String iconName = 'check_circle',
    bool enableReminder = false,
    String? reminderTime,
    String? reminderMessage,
  }) async {
    final authUserId = AuthHelper.requireAuthUserId(session);
    HabitValidation.validateHabitInput(
      name: name,
      category: category,
      frequencyType: frequencyType,
      selectedWeekdays: selectedWeekdays,
      weeklyTargetCount: weeklyTargetCount,
      targetCount: targetCount,
      startDate: startDate,
      colorHex: colorHex,
    );
    if (enableReminder) {
      HabitValidation.validateTimeString(reminderTime ?? '');
    }

    final normalizedWeekdays = frequencyType == 'weekdays'
        ? (selectedWeekdays!.toSet().toList()..sort())
        : null;
    final normalizedWeeklyTarget = switch (frequencyType) {
      'weekly' => 1,
      'custom_weekly' => weeklyTargetCount,
      _ => 1,
    };

    return session.db.transaction((transaction) async {
      final now = DateTime.now().toUtc();
      final created = await Habit.db.insertRow(
        session,
        Habit(
          userId: authUserId,
          name: name.trim(),
          description:
              description?.trim().isEmpty == true ? null : description?.trim(),
          category: category,
          frequencyType: frequencyType,
          selectedWeekdays: normalizedWeekdays,
          weeklyTargetCount: normalizedWeeklyTarget,
          targetCount: targetCount,
          unitLabel:
              unitLabel?.trim().isEmpty == true ? null : unitLabel?.trim(),
          startDate: startDate,
          colorHex: colorHex.toUpperCase(),
          iconName: iconName,
          isActive: true,
          createdAt: now,
          updatedAt: now,
        ),
        transaction: transaction,
      );

      if (enableReminder && reminderTime != null) {
        await HabitReminder.db.insertRow(
          session,
          HabitReminder(
            habitId: created.id!,
            userId: authUserId,
            reminderTime: reminderTime,
            isEnabled: true,
            daysOfWeek: normalizedWeekdays,
            message: reminderMessage?.trim().isEmpty == true
                ? null
                : reminderMessage?.trim(),
            createdAt: now,
            updatedAt: now,
          ),
          transaction: transaction,
        );
      }

      return created;
    });
  }

  /// Updates an existing habit owned by the authenticated user.
  Future<Habit> updateHabit(
    Session session, {
    required int habitId,
    required String name,
    String? description,
    required String category,
    required String frequencyType,
    List<int>? selectedWeekdays,
    int weeklyTargetCount = 1,
    int targetCount = 1,
    String? unitLabel,
    required String startDate,
    required String colorHex,
    String iconName = 'check_circle',
    required bool isActive,
  }) async {
    final authUserId = AuthHelper.requireAuthUserId(session);
    HabitValidation.validateHabitInput(
      name: name,
      category: category,
      frequencyType: frequencyType,
      selectedWeekdays: selectedWeekdays,
      weeklyTargetCount: weeklyTargetCount,
      targetCount: targetCount,
      startDate: startDate,
      colorHex: colorHex,
    );

    final habit = await HabitAnalyticsHelper.requireOwnedHabit(
      session,
      habitId,
      authUserId,
    );

    final normalizedWeekdays = frequencyType == 'weekdays'
        ? (selectedWeekdays!.toSet().toList()..sort())
        : null;
    final normalizedWeeklyTarget = switch (frequencyType) {
      'weekly' => 1,
      'custom_weekly' => weeklyTargetCount,
      _ => 1,
    };

    habit
      ..name = name.trim()
      ..description =
          description?.trim().isEmpty == true ? null : description?.trim()
      ..category = category
      ..frequencyType = frequencyType
      ..selectedWeekdays = normalizedWeekdays
      ..weeklyTargetCount = normalizedWeeklyTarget
      ..targetCount = targetCount
      ..unitLabel =
          unitLabel?.trim().isEmpty == true ? null : unitLabel?.trim()
      ..startDate = startDate
      ..colorHex = colorHex.toUpperCase()
      ..iconName = iconName
      ..isActive = isActive
      ..updatedAt = DateTime.now().toUtc();

    return Habit.db.updateRow(session, habit);
  }

  /// Activates or deactivates an owned habit.
  Future<Habit> toggleHabitActive(
    Session session,
    int habitId,
    bool isActive,
  ) async {
    final authUserId = AuthHelper.requireAuthUserId(session);
    final habit = await HabitAnalyticsHelper.requireOwnedHabit(
      session,
      habitId,
      authUserId,
    );
    habit
      ..isActive = isActive
      ..updatedAt = DateTime.now().toUtc();
    return Habit.db.updateRow(session, habit);
  }

  /// Deletes an owned habit and cascades its completions and reminders.
  Future<bool> deleteHabit(Session session, int habitId) async {
    final authUserId = AuthHelper.requireAuthUserId(session);
    final habit = await HabitAnalyticsHelper.requireOwnedHabit(
      session,
      habitId,
      authUserId,
    );
    await Habit.db.deleteRow(session, habit);
    return true;
  }

  /// Lists the authenticated user's habits with live progress and streak data.
  Future<List<HabitWithProgress>> getHabits(
    Session session, {
    bool? activeOnly,
    String? category,
    String? todayDate,
  }) async {
    final authUserId = AuthHelper.requireAuthUserId(session);
    final refDate = HabitAnalyticsHelper.resolveReferenceDate(todayDate);
    final dataset = await HabitAnalyticsHelper.loadUserDataset(
      session,
      authUserId,
    );

    final results = <HabitWithProgress>[];
    for (final habit in dataset.habits) {
      if (activeOnly != null && habit.isActive != activeOnly) continue;
      if (category != null &&
          category.isNotEmpty &&
          category != 'All' &&
          habit.category != category) {
        continue;
      }

      results.add(
        HabitAnalyticsHelper.buildHabitWithProgress(
          habit: habit,
          completions: dataset.completionsByHabit[habit.id!] ?? const [],
          reminder: dataset.remindersByHabit[habit.id!],
          targetDate: refDate,
          streakReferenceDate: refDate,
        ),
      );
    }
    return results;
  }

  /// Returns detailed habit state, today's completion, reminder, and streaks.
  Future<HabitWithProgress> getHabitDetails(
    Session session,
    int habitId, {
    String? todayDate,
  }) async {
    final authUserId = AuthHelper.requireAuthUserId(session);
    final refDate = HabitAnalyticsHelper.resolveReferenceDate(todayDate);
    final habit = await HabitAnalyticsHelper.requireOwnedHabit(
      session,
      habitId,
      authUserId,
    );
    final completions = await HabitCompletion.db.find(
      session,
      where: (t) => t.habitId.equals(habitId) & t.userId.equals(authUserId),
      orderBy: (t) => t.completedDate.desc(),
    );
    final reminder = await HabitReminder.db.findFirstRow(
      session,
      where: (t) => t.habitId.equals(habitId) & t.userId.equals(authUserId),
    );

    return HabitAnalyticsHelper.buildHabitWithProgress(
      habit: habit,
      completions: completions,
      reminder: reminder,
      targetDate: refDate,
      streakReferenceDate: refDate,
    );
  }

  /// Returns full streak, missed-day, completion-rate, and recent completion stats.
  Future<HabitStatistics> getHabitStatistics(
    Session session,
    int habitId, {
    String? todayDate,
  }) async {
    final authUserId = AuthHelper.requireAuthUserId(session);
    final refDate = HabitAnalyticsHelper.resolveReferenceDate(todayDate);
    final habit = await HabitAnalyticsHelper.requireOwnedHabit(
      session,
      habitId,
      authUserId,
    );
    final completions = await HabitCompletion.db.find(
      session,
      where: (t) => t.habitId.equals(habitId) & t.userId.equals(authUserId),
      orderBy: (t) => t.completedDate.desc(),
    );
    return HabitScheduleService.computeStatistics(habit, completions, refDate);
  }
}
