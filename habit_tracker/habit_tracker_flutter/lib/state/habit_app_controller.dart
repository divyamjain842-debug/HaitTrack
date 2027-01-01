import 'package:flutter/foundation.dart';
import 'package:habit_tracker_client/habit_tracker_client.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart'
    hide UserProfile;

import '../client.dart';
import '../services/reminder_notification_service.dart';
import '../utils/date_utils_helper.dart';

/// Central application controller synchronizing UI state with Serverpod endpoints.
class HabitAppController extends ChangeNotifier {
  UserProfile? profile;
  DashboardSummary? dashboard;
  List<HabitWithProgress> habits = const [];
  List<HabitReminder> reminders = const [];
  bool isLoading = false;
  String? errorMessage;

  /// Loads profile, dashboard summary, habits, and reminders from PostgreSQL.
  Future<void> refreshAll() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      final today = DateUtilsHelper.todayDateStr();
      final results = await Future.wait([
        client.profile.getProfile(),
        client.dashboard.getDashboardSummary(todayDate: today),
        client.habit.getHabits(todayDate: today),
        client.reminder.getReminders(),
      ]);

      profile = results[0] as UserProfile;
      dashboard = results[1] as DashboardSummary;
      habits = results[2] as List<HabitWithProgress>;
      reminders = results[3] as List<HabitReminder>;

      await ReminderNotificationService.instance.syncHabitReminders(
        globalEnabled: profile?.notificationsEnabled ?? true,
        habits: habits,
      );
    } catch (e) {
      errorMessage = DateUtilsHelper.errorMessage(e);
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  /// Marks a habit completed (or increments its progress count) for [date].
  Future<void> markCompleted({
    required int habitId,
    required String date,
    int incrementBy = 1,
    String? note,
  }) async {
    await client.completion.markCompleted(
      habitId: habitId,
      date: date,
      incrementBy: incrementBy,
      note: note,
    );
    await refreshAll();
  }

  /// Undoes a habit completion on [date].
  Future<void> undoCompletion({
    required int habitId,
    required String date,
    bool removeAll = true,
  }) async {
    await client.completion.undoCompletion(
      habitId: habitId,
      date: date,
      removeAll: removeAll,
    );
    await refreshAll();
  }

  /// Updates or saves a daily note for [habitId] on [date].
  Future<void> saveNote({
    required int habitId,
    required String date,
    String? note,
  }) async {
    await client.completion.updateNote(
      habitId: habitId,
      date: date,
      note: note,
    );
    await refreshAll();
  }

  /// Toggles a habit's active state.
  Future<void> toggleHabitActive(int habitId, bool isActive) async {
    await client.habit.toggleHabitActive(habitId, isActive);
    await refreshAll();
  }

  /// Deletes a habit permanently.
  Future<void> deleteHabit(int habitId) async {
    await client.habit.deleteHabit(habitId);
    await refreshAll();
  }

  /// Updates user profile and global reminder preferences.
  Future<void> updateProfile({
    required String fullName,
    String? bio,
    required int dailyGoalTarget,
    required String timezone,
    required bool notificationsEnabled,
    required String defaultReminderTime,
  }) async {
    profile = await client.profile.updateProfile(
      fullName: fullName,
      bio: bio,
      dailyGoalTarget: dailyGoalTarget,
      timezone: timezone,
      notificationsEnabled: notificationsEnabled,
      defaultReminderTime: defaultReminderTime,
    );
    await ReminderNotificationService.instance.syncHabitReminders(
      globalEnabled: profile?.notificationsEnabled ?? true,
      habits: habits,
    );
    notifyListeners();
  }

  /// Upserts a reminder for [habitId] and refreshes state.
  Future<void> upsertReminder({
    required int habitId,
    required String reminderTime,
    required bool isEnabled,
    List<int>? daysOfWeek,
    String? message,
  }) async {
    await client.reminder.upsertReminder(
      habitId: habitId,
      reminderTime: reminderTime,
      isEnabled: isEnabled,
      daysOfWeek: daysOfWeek,
      message: message,
    );
    await refreshAll();
  }

  /// Signs out the current user from both server and local session storage.
  Future<void> signOut() async {
    try {
      await client.habitAuth.logout();
    } catch (_) {
      // Proceed with client sign-out even if token was already expired.
    }
    await client.auth.signOutDevice();
    profile = null;
    dashboard = null;
    habits = const [];
    reminders = const [];
    notifyListeners();
  }
}
