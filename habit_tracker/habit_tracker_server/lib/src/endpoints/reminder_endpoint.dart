import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/auth_helper.dart';
import '../services/habit_analytics_helper.dart';
import '../services/habit_validation.dart';

/// Authenticated endpoint for managing per-habit reminder schedules.
class ReminderEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Lists all reminders configured by the authenticated user.
  Future<List<HabitReminder>> getReminders(Session session) async {
    final authUserId = AuthHelper.requireAuthUserId(session);
    return HabitReminder.db.find(
      session,
      where: (t) => t.userId.equals(authUserId),
      orderBy: (t) => t.reminderTime,
    );
  }

  /// Creates or updates the reminder for an owned habit.
  Future<HabitReminder> upsertReminder(
    Session session, {
    required int habitId,
    required String reminderTime,
    required bool isEnabled,
    List<int>? daysOfWeek,
    String? message,
  }) async {
    final authUserId = AuthHelper.requireAuthUserId(session);
    HabitValidation.validateTimeString(reminderTime);
    if (daysOfWeek != null && daysOfWeek.any((d) => d < 1 || d > 7)) {
      throw AppException(
        message: 'Reminder weekdays must be between 1 and 7.',
        code: 'VALIDATION_ERROR',
      );
    }

    await HabitAnalyticsHelper.requireOwnedHabit(session, habitId, authUserId);

    final normalizedDays = daysOfWeek == null || daysOfWeek.isEmpty
        ? null
        : (daysOfWeek.toSet().toList()..sort());
    final trimmedMessage =
        message?.trim().isEmpty == true ? null : message?.trim();
    final now = DateTime.now().toUtc();

    final existing = await HabitReminder.db.findFirstRow(
      session,
      where: (t) => t.habitId.equals(habitId) & t.userId.equals(authUserId),
    );

    if (existing != null) {
      existing
        ..reminderTime = reminderTime
        ..isEnabled = isEnabled
        ..daysOfWeek = normalizedDays
        ..message = trimmedMessage
        ..updatedAt = now;
      return HabitReminder.db.updateRow(session, existing);
    }

    return HabitReminder.db.insertRow(
      session,
      HabitReminder(
        habitId: habitId,
        userId: authUserId,
        reminderTime: reminderTime,
        isEnabled: isEnabled,
        daysOfWeek: normalizedDays,
        message: trimmedMessage,
        createdAt: now,
        updatedAt: now,
      ),
    );
  }

  /// Deletes the reminder for an owned habit.
  Future<bool> deleteReminder(Session session, int habitId) async {
    final authUserId = AuthHelper.requireAuthUserId(session);
    await HabitAnalyticsHelper.requireOwnedHabit(session, habitId, authUserId);
    final existing = await HabitReminder.db.findFirstRow(
      session,
      where: (t) => t.habitId.equals(habitId) & t.userId.equals(authUserId),
    );
    if (existing == null) return false;
    await HabitReminder.db.deleteRow(session, existing);
    return true;
  }
}
