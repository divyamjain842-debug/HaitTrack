import 'dart:math';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'habit_schedule_service.dart';
import 'habit_validation.dart';

/// Shared database-backed query and aggregation helpers for habits, completions,
/// reminders, and analytics summaries.
abstract final class HabitAnalyticsHelper {
  /// Loads a habit and verifies ownership by [authUserId].
  static Future<Habit> requireOwnedHabit(
    Session session,
    int habitId,
    UuidValue authUserId, {
    Transaction? transaction,
  }) async {
    final habit = await Habit.db.findById(
      session,
      habitId,
      transaction: transaction,
    );
    if (habit == null) {
      throw AppException(
        message: 'Habit not found.',
        code: 'NOT_FOUND',
      );
    }
    if (habit.userId != authUserId) {
      throw AppException(
        message: 'You do not have permission to access this habit.',
        code: 'FORBIDDEN',
      );
    }
    return habit;
  }

  /// Loads all habits, completions, and reminders for [authUserId] in batch.
  static Future<UserHabitDataset> loadUserDataset(
    Session session,
    UuidValue authUserId,
  ) async {
    final habits = await Habit.db.find(
      session,
      where: (t) => t.userId.equals(authUserId),
      orderBy: (t) => t.createdAt.desc(),
    );
    final completions = await HabitCompletion.db.find(
      session,
      where: (t) => t.userId.equals(authUserId),
      orderBy: (t) => t.completedDate.desc(),
    );
    final reminders = await HabitReminder.db.find(
      session,
      where: (t) => t.userId.equals(authUserId),
    );

    final completionsByHabit = <int, List<HabitCompletion>>{};
    for (final c in completions) {
      completionsByHabit.putIfAbsent(c.habitId, () => []).add(c);
    }

    final remindersByHabit = <int, HabitReminder>{
      for (final r in reminders) r.habitId: r,
    };

    return UserHabitDataset(
      habits: habits,
      allCompletions: completions,
      completionsByHabit: completionsByHabit,
      remindersByHabit: remindersByHabit,
    );
  }

  /// Builds a [HabitWithProgress] view for [habit] on [targetDate].
  static HabitWithProgress buildHabitWithProgress({
    required Habit habit,
    required List<HabitCompletion> completions,
    required HabitReminder? reminder,
    required DateTime targetDate,
    required DateTime streakReferenceDate,
  }) {
    final targetDateStr = HabitScheduleService.formatDate(targetDate);
    HabitCompletion? targetCompletion;
    for (final c in completions) {
      if (c.completedDate == targetDateStr) {
        targetCompletion = c;
        break;
      }
    }

    final stats = HabitScheduleService.computeStatistics(
      habit,
      completions,
      streakReferenceDate,
    );

    return HabitWithProgress(
      habit: habit,
      isScheduledOnDate: HabitScheduleService.isScheduledOnDate(
        habit,
        targetDate,
      ),
      todayCompletion: targetCompletion,
      currentStreak: stats.currentStreak,
      longestStreak: stats.longestStreak,
      totalCompletedDays: stats.totalCompletedDays,
      missedDays: stats.missedDays,
      completionPercentage: stats.completionPercentage,
      reminder: reminder,
    );
  }

  /// Computes a [DailyProgressSummary] for [targetDate].
  static DailyProgressSummary buildDailySummary({
    required UserHabitDataset dataset,
    required DateTime targetDate,
    required DateTime todayDate,
  }) {
    final dateStr = HabitScheduleService.formatDate(targetDate);
    final items = <HabitWithProgress>[];
    var totalScheduled = 0;
    var completedCount = 0;
    var pendingCount = 0;
    var missedCount = 0;

    for (final habit in dataset.habits) {
      final completions = dataset.completionsByHabit[habit.id!] ?? const [];
      final item = buildHabitWithProgress(
        habit: habit,
        completions: completions,
        reminder: dataset.remindersByHabit[habit.id!],
        targetDate: targetDate,
        streakReferenceDate: todayDate,
      );

      final hasCompletionOnDate = item.todayCompletion?.isCompleted == true;
      if (!habit.isActive && !hasCompletionOnDate && item.todayCompletion == null) {
        continue;
      }
      if (!item.isScheduledOnDate && item.todayCompletion == null) {
        continue;
      }

      items.add(item);

      if (habit.frequencyType == 'weekly' ||
          habit.frequencyType == 'custom_weekly') {
        final weekStart = HabitScheduleService.startOfIsoWeek(targetDate);
        final weekEnd = HabitScheduleService.endOfIsoWeek(targetDate);
        final weekTarget = HabitScheduleService.effectiveWeeklyTarget(habit);
        final doneInWeek = HabitScheduleService.countCompletionsInRange(
          completions,
          weekStart,
          weekEnd,
        );
        if (hasCompletionOnDate) {
          totalScheduled++;
          completedCount++;
        } else if (doneInWeek < weekTarget && !targetDate.isBefore(todayDate)) {
          totalScheduled++;
          pendingCount++;
        } else if (doneInWeek < weekTarget &&
            targetDate.isBefore(todayDate) &&
            targetDate.weekday == DateTime.sunday) {
          totalScheduled++;
          missedCount++;
        }
      } else if (item.isScheduledOnDate) {
        totalScheduled++;
        if (hasCompletionOnDate) {
          completedCount++;
        } else if (!targetDate.isBefore(todayDate)) {
          pendingCount++;
        } else {
          missedCount++;
        }
      }
    }

    final percentage = totalScheduled == 0
        ? 0.0
        : min(100.0, (completedCount / totalScheduled) * 100.0);

    return DailyProgressSummary(
      date: dateStr,
      totalScheduled: totalScheduled,
      completedCount: completedCount,
      pendingCount: pendingCount,
      missedCount: missedCount,
      completionPercentage: double.parse(percentage.toStringAsFixed(1)),
      items: items,
    );
  }

  /// Computes a [WeeklyProgressSummary] for the ISO week containing [referenceDate].
  static WeeklyProgressSummary buildWeeklySummary({
    required UserHabitDataset dataset,
    required DateTime referenceDate,
    required DateTime todayDate,
  }) {
    final weekStart = HabitScheduleService.startOfIsoWeek(referenceDate);
    final weekEnd = weekStart.add(const Duration(days: 6));

    final days = <WeeklyDayPoint>[];
    var totalScheduled = 0;
    var totalCompleted = 0;

    for (var i = 0; i < 7; i++) {
      final day = weekStart.add(Duration(days: i));
      final daySummary = buildDailySummary(
        dataset: dataset,
        targetDate: day,
        todayDate: todayDate,
      );
      totalScheduled += daySummary.totalScheduled;
      totalCompleted += daySummary.completedCount;
      days.add(
        WeeklyDayPoint(
          date: daySummary.date,
          weekdayLabel: HabitScheduleService.weekdayLabel(day),
          scheduledCount: daySummary.totalScheduled,
          completedCount: daySummary.completedCount,
          completionPercentage: daySummary.completionPercentage,
        ),
      );
    }

    final habitSummaries = <HabitPeriodSummary>[];
    for (final habit in dataset.habits) {
      if (!habit.isActive) continue;
      final completions = dataset.completionsByHabit[habit.id!] ?? const [];
      final scheduled = HabitScheduleService.countScheduledInRange(
        habit,
        weekStart,
        weekEnd,
      );
      if (scheduled == 0) continue;
      final completed = HabitScheduleService.countCompletionsInRange(
        completions,
        weekStart,
        weekEnd,
      );
      final stats = HabitScheduleService.computeStatistics(
        habit,
        completions,
        todayDate,
      );
      final pct = min(100.0, (completed / scheduled) * 100.0);
      habitSummaries.add(
        HabitPeriodSummary(
          habit: habit,
          scheduledCount: scheduled,
          completedCount: completed,
          targetCount: scheduled,
          completionPercentage: double.parse(pct.toStringAsFixed(1)),
          currentStreak: stats.currentStreak,
        ),
      );
    }

    final weeklyPct = totalScheduled == 0
        ? 0.0
        : min(100.0, (totalCompleted / totalScheduled) * 100.0);

    return WeeklyProgressSummary(
      weekStartDate: HabitScheduleService.formatDate(weekStart),
      weekEndDate: HabitScheduleService.formatDate(weekEnd),
      totalScheduled: totalScheduled,
      totalCompleted: totalCompleted,
      completionPercentage: double.parse(weeklyPct.toStringAsFixed(1)),
      days: days,
      habitSummaries: habitSummaries,
    );
  }

  /// Computes a [MonthlyProgressSummary] for [year] and [month].
  static MonthlyProgressSummary buildMonthlySummary({
    required UserHabitDataset dataset,
    required int year,
    required int month,
    required DateTime todayDate,
  }) {
    if (month < 1 || month > 12 || year < 2000 || year > 2100) {
      throw AppException(
        message: 'Invalid month or year.',
        code: 'VALIDATION_ERROR',
      );
    }

    final monthStart = DateTime.utc(year, month, 1);
    final nextMonthStart =
        month == 12 ? DateTime.utc(year + 1, 1, 1) : DateTime.utc(year, month + 1, 1);
    final monthEnd = nextMonthStart.subtract(const Duration(days: 1));

    final days = <CalendarDaySummary>[];
    var totalScheduled = 0;
    var totalCompleted = 0;

    var cursor = monthStart;
    while (!cursor.isAfter(monthEnd)) {
      final daily = buildDailySummary(
        dataset: dataset,
        targetDate: cursor,
        todayDate: todayDate,
      );
      totalScheduled += daily.totalScheduled;
      totalCompleted += daily.completedCount;

      final String status;
      if (daily.totalScheduled == 0) {
        status = 'none';
      } else if (daily.completedCount >= daily.totalScheduled) {
        status = 'completed';
      } else if (daily.completedCount > 0) {
        status = 'partial';
      } else if (daily.missedCount > 0) {
        status = 'missed';
      } else {
        status = 'pending';
      }

      days.add(
        CalendarDaySummary(
          date: daily.date,
          scheduledCount: daily.totalScheduled,
          completedCount: daily.completedCount,
          missedCount: daily.missedCount,
          pendingCount: daily.pendingCount,
          completionPercentage: daily.completionPercentage,
          status: status,
        ),
      );

      cursor = cursor.add(const Duration(days: 1));
    }

    final habitSummaries = <HabitPeriodSummary>[];
    for (final habit in dataset.habits) {
      if (!habit.isActive) continue;
      final completions = dataset.completionsByHabit[habit.id!] ?? const [];
      final scheduled = HabitScheduleService.countScheduledInRange(
        habit,
        monthStart,
        monthEnd,
      );
      if (scheduled == 0) continue;
      final completed = HabitScheduleService.countCompletionsInRange(
        completions,
        monthStart,
        monthEnd,
      );
      final stats = HabitScheduleService.computeStatistics(
        habit,
        completions,
        todayDate,
      );
      final pct = min(100.0, (completed / scheduled) * 100.0);
      habitSummaries.add(
        HabitPeriodSummary(
          habit: habit,
          scheduledCount: scheduled,
          completedCount: completed,
          targetCount: scheduled,
          completionPercentage: double.parse(pct.toStringAsFixed(1)),
          currentStreak: stats.currentStreak,
        ),
      );
    }

    final monthlyPct = totalScheduled == 0
        ? 0.0
        : min(100.0, (totalCompleted / totalScheduled) * 100.0);

    return MonthlyProgressSummary(
      year: year,
      month: month,
      totalScheduled: totalScheduled,
      totalCompleted: totalCompleted,
      completionPercentage: double.parse(monthlyPct.toStringAsFixed(1)),
      days: days,
      habitSummaries: habitSummaries,
    );
  }

  /// Resolves a client-supplied date string or defaults to UTC today.
  static DateTime resolveReferenceDate(String? dateStr) {
    if (dateStr == null || dateStr.trim().isEmpty) {
      final now = DateTime.now().toUtc();
      return DateTime.utc(now.year, now.month, now.day);
    }
    return HabitValidation.validateDateString(dateStr);
  }
}

/// In-memory container of all habits, completions, and reminders for one user.
class UserHabitDataset {
  final List<Habit> habits;
  final List<HabitCompletion> allCompletions;
  final Map<int, List<HabitCompletion>> completionsByHabit;
  final Map<int, HabitReminder> remindersByHabit;

  const UserHabitDataset({
    required this.habits,
    required this.allCompletions,
    required this.completionsByHabit,
    required this.remindersByHabit,
  });
}
