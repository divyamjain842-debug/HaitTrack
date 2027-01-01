import 'dart:math';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/auth_helper.dart';
import '../services/habit_analytics_helper.dart';
import '../services/habit_schedule_service.dart';
import '../services/habit_validation.dart';

/// Authenticated endpoint for daily completion tracking, duplicate prevention,
/// daily notes, and daily/weekly/monthly progress summaries.
class CompletionEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Marks a habit completed (or increments multi-count progress) for [date].
  ///
  /// Enforces ownership and prevents duplicate completion records when the
  /// habit is already marked completed on [date].
  Future<HabitCompletion> markCompleted(
    Session session, {
    required int habitId,
    required String date,
    int incrementBy = 1,
    String? note,
  }) async {
    final authUserId = AuthHelper.requireAuthUserId(session);
    final parsedDate = HabitValidation.validateDateString(date);
    if (incrementBy < 1 || incrementBy > 100) {
      throw AppException(
        message: 'Increment must be between 1 and 100.',
        code: 'VALIDATION_ERROR',
      );
    }

    final habit = await HabitAnalyticsHelper.requireOwnedHabit(
      session,
      habitId,
      authUserId,
    );

    final start = HabitScheduleService.parseDate(habit.startDate);
    if (parsedDate.isBefore(start)) {
      throw AppException(
        message:
            'Cannot mark completion before the habit start date (${habit.startDate}).',
        code: 'VALIDATION_ERROR',
      );
    }

    final existing = await HabitCompletion.db.findFirstRow(
      session,
      where: (t) =>
          t.habitId.equals(habitId) & t.completedDate.equals(date),
    );

    final now = DateTime.now().toUtc();
    if (existing != null) {
      if (existing.isCompleted) {
        throw AppException(
          message: 'Habit is already completed for $date.',
          code: 'DUPLICATE_COMPLETION',
        );
      }

      final nextCount = min(habit.targetCount, existing.completedCount + incrementBy);
      existing
        ..completedCount = nextCount
        ..isCompleted = nextCount >= habit.targetCount
        ..note = note != null
            ? (note.trim().isEmpty ? null : note.trim())
            : existing.note
        ..updatedAt = now;
      return HabitCompletion.db.updateRow(session, existing);
    }

    final initialCount = min(habit.targetCount, incrementBy);
    try {
      return await HabitCompletion.db.insertRow(
        session,
        HabitCompletion(
          habitId: habitId,
          userId: authUserId,
          completedDate: date,
          completedCount: initialCount,
          isCompleted: initialCount >= habit.targetCount,
          note: note?.trim().isEmpty == true ? null : note?.trim(),
          createdAt: now,
          updatedAt: now,
        ),
      );
    } on DatabaseQueryException {
      throw AppException(
        message: 'Habit is already completed for $date.',
        code: 'DUPLICATE_COMPLETION',
      );
    }
  }

  /// Undoes a completion for [habitId] on [date].
  Future<bool> undoCompletion(
    Session session, {
    required int habitId,
    required String date,
    bool removeAll = true,
  }) async {
    final authUserId = AuthHelper.requireAuthUserId(session);
    HabitValidation.validateDateString(date);
    await HabitAnalyticsHelper.requireOwnedHabit(session, habitId, authUserId);

    final existing = await HabitCompletion.db.findFirstRow(
      session,
      where: (t) =>
          t.habitId.equals(habitId) &
          t.userId.equals(authUserId) &
          t.completedDate.equals(date),
    );
    if (existing == null) {
      return false;
    }

    if (removeAll || existing.completedCount <= 1) {
      await HabitCompletion.db.deleteRow(session, existing);
      return true;
    }

    existing
      ..completedCount = existing.completedCount - 1
      ..isCompleted = false
      ..updatedAt = DateTime.now().toUtc();
    await HabitCompletion.db.updateRow(session, existing);
    return true;
  }

  /// Saves or updates a daily note for [habitId] on [date].
  Future<HabitCompletion> updateNote(
    Session session, {
    required int habitId,
    required String date,
    String? note,
  }) async {
    final authUserId = AuthHelper.requireAuthUserId(session);
    HabitValidation.validateDateString(date);
    await HabitAnalyticsHelper.requireOwnedHabit(session, habitId, authUserId);

    final trimmed = note?.trim().isEmpty == true ? null : note?.trim();
    final now = DateTime.now().toUtc();
    final existing = await HabitCompletion.db.findFirstRow(
      session,
      where: (t) =>
          t.habitId.equals(habitId) &
          t.userId.equals(authUserId) &
          t.completedDate.equals(date),
    );

    if (existing != null) {
      existing
        ..note = trimmed
        ..updatedAt = now;
      return HabitCompletion.db.updateRow(session, existing);
    }

    return HabitCompletion.db.insertRow(
      session,
      HabitCompletion(
        habitId: habitId,
        userId: authUserId,
        completedDate: date,
        completedCount: 0,
        isCompleted: false,
        note: trimmed,
        createdAt: now,
        updatedAt: now,
      ),
    );
  }

  /// Returns daily progress for [date] (evaluated relative to [todayDate]).
  Future<DailyProgressSummary> getDailyProgress(
    Session session, {
    required String date,
    String? todayDate,
  }) async {
    final authUserId = AuthHelper.requireAuthUserId(session);
    final targetDate = HabitValidation.validateDateString(date);
    final refToday = HabitAnalyticsHelper.resolveReferenceDate(
      todayDate ?? date,
    );
    final dataset = await HabitAnalyticsHelper.loadUserDataset(
      session,
      authUserId,
    );
    return HabitAnalyticsHelper.buildDailySummary(
      dataset: dataset,
      targetDate: targetDate,
      todayDate: refToday,
    );
  }

  /// Returns weekly progress for the ISO week containing [referenceDate].
  Future<WeeklyProgressSummary> getWeeklyProgress(
    Session session, {
    required String referenceDate,
    String? todayDate,
  }) async {
    final authUserId = AuthHelper.requireAuthUserId(session);
    final parsedRef = HabitValidation.validateDateString(referenceDate);
    final refToday = HabitAnalyticsHelper.resolveReferenceDate(
      todayDate ?? referenceDate,
    );
    final dataset = await HabitAnalyticsHelper.loadUserDataset(
      session,
      authUserId,
    );
    return HabitAnalyticsHelper.buildWeeklySummary(
      dataset: dataset,
      referenceDate: parsedRef,
      todayDate: refToday,
    );
  }

  /// Returns monthly calendar statuses and per-habit progress for [year]/[month].
  Future<MonthlyProgressSummary> getMonthlyProgress(
    Session session, {
    required int year,
    required int month,
    String? todayDate,
  }) async {
    final authUserId = AuthHelper.requireAuthUserId(session);
    final refToday = HabitAnalyticsHelper.resolveReferenceDate(todayDate);
    final dataset = await HabitAnalyticsHelper.loadUserDataset(
      session,
      authUserId,
    );
    return HabitAnalyticsHelper.buildMonthlySummary(
      dataset: dataset,
      year: year,
      month: month,
      todayDate: refToday,
    );
  }
}
