import 'dart:math';

import '../generated/protocol.dart';
import 'habit_validation.dart';

/// Pure schedule, streak, and analytics computation service backed by habit
/// configuration and completion records.
abstract final class HabitScheduleService {
  static const List<String> _weekdayLabels = [
    'Mon',
    'Tue',
    'Wed',
    'Thu',
    'Fri',
    'Sat',
    'Sun',
  ];

  /// Formats a [DateTime] as canonical YYYY-MM-DD.
  static String formatDate(DateTime date) {
    final y = date.year.toString().padLeft(4, '0');
    final m = date.month.toString().padLeft(2, '0');
    final d = date.day.toString().padLeft(2, '0');
    return '$y-$m-$d';
  }

  /// Parses YYYY-MM-DD into a normalized UTC midnight [DateTime].
  static DateTime parseDate(String date) =>
      HabitValidation.validateDateString(date);

  /// Returns Monday of the ISO week containing [date].
  static DateTime startOfIsoWeek(DateTime date) =>
      DateTime.utc(date.year, date.month, date.day)
          .subtract(Duration(days: date.weekday - 1));

  /// Returns Sunday of the ISO week containing [date].
  static DateTime endOfIsoWeek(DateTime date) =>
      startOfIsoWeek(date).add(const Duration(days: 6));

  /// Returns weekday short label ('Mon'..'Sun') for a date.
  static String weekdayLabel(DateTime date) => _weekdayLabels[date.weekday - 1];

  /// Returns true if [habit] is scheduled/available on [date].
  static bool isScheduledOnDate(Habit habit, DateTime date) {
    final start = parseDate(habit.startDate);
    if (date.isBefore(start)) return false;

    switch (habit.frequencyType) {
      case 'daily':
        return true;
      case 'weekdays':
        final days = habit.selectedWeekdays ?? const [];
        return days.contains(date.weekday);
      case 'weekly':
      case 'custom_weekly':
        return true;
      default:
        return false;
    }
  }

  /// Effective weekly target count for weekly/custom_weekly habits.
  static int effectiveWeeklyTarget(Habit habit) {
    if (habit.frequencyType == 'weekly') return 1;
    if (habit.frequencyType == 'custom_weekly') {
      return habit.weeklyTargetCount.clamp(1, 7);
    }
    return 7;
  }

  /// Computes accurate streak and completion stats up to [referenceDate].
  static HabitStatistics computeStatistics(
    Habit habit,
    List<HabitCompletion> completions,
    DateTime referenceDate,
  ) {
    final start = parseDate(habit.startDate);
    final completedDates = <String>{
      for (final c in completions)
        if (c.isCompleted) c.completedDate,
    };

    final sortedRecent = [...completions]
      ..sort((a, b) => b.completedDate.compareTo(a.completedDate));

    if (referenceDate.isBefore(start)) {
      return HabitStatistics(
        habitId: habit.id ?? 0,
        currentStreak: 0,
        longestStreak: 0,
        totalCompletedDays: completedDates.length,
        totalScheduledDays: 0,
        missedDays: 0,
        completionPercentage: 0.0,
        recentCompletions: sortedRecent.take(30).toList(),
      );
    }

    if (habit.frequencyType == 'weekly' ||
        habit.frequencyType == 'custom_weekly') {
      return _computeWeeklyStatistics(
        habit: habit,
        start: start,
        referenceDate: referenceDate,
        completedDates: completedDates,
        recentCompletions: sortedRecent.take(30).toList(),
      );
    }

    return _computeDailyOrWeekdayStatistics(
      habit: habit,
      start: start,
      referenceDate: referenceDate,
      completedDates: completedDates,
      recentCompletions: sortedRecent.take(30).toList(),
    );
  }

  static HabitStatistics _computeDailyOrWeekdayStatistics({
    required Habit habit,
    required DateTime start,
    required DateTime referenceDate,
    required Set<String> completedDates,
    required List<HabitCompletion> recentCompletions,
  }) {
    var runningStreak = 0;
    var longestStreak = 0;
    var totalScheduled = 0;
    var totalCompletedInRange = 0;
    var missedDays = 0;

    final refKey = formatDate(referenceDate);
    var cursor = start;
    while (!cursor.isAfter(referenceDate)) {
      if (isScheduledOnDate(habit, cursor)) {
        totalScheduled++;
        final key = formatDate(cursor);
        final isDone = completedDates.contains(key);
        if (isDone) {
          totalCompletedInRange++;
          runningStreak++;
          if (runningStreak > longestStreak) {
            longestStreak = runningStreak;
          }
        } else if (cursor.isBefore(referenceDate)) {
          missedDays++;
          runningStreak = 0;
        }
      }
      cursor = cursor.add(const Duration(days: 1));
    }

    final todayScheduledAndPending =
        isScheduledOnDate(habit, referenceDate) && !completedDates.contains(refKey);
    final denominator = todayScheduledAndPending && totalScheduled > 1
        ? totalScheduled - 1
        : totalScheduled;
    final percentage = denominator <= 0
        ? 0.0
        : min(100.0, (totalCompletedInRange / denominator) * 100.0);

    return HabitStatistics(
      habitId: habit.id ?? 0,
      currentStreak: runningStreak,
      longestStreak: longestStreak,
      totalCompletedDays: totalCompletedInRange,
      totalScheduledDays: totalScheduled,
      missedDays: missedDays,
      completionPercentage: double.parse(percentage.toStringAsFixed(1)),
      recentCompletions: recentCompletions,
    );
  }

  static HabitStatistics _computeWeeklyStatistics({
    required Habit habit,
    required DateTime start,
    required DateTime referenceDate,
    required Set<String> completedDates,
    required List<HabitCompletion> recentCompletions,
  }) {
    final weeklyTarget = effectiveWeeklyTarget(habit);
    final firstWeekStart = startOfIsoWeek(start);
    final lastWeekStart = startOfIsoWeek(referenceDate);

    var runningStreak = 0;
    var longestStreak = 0;
    var totalCompleted = 0;
    var totalScheduledTargets = 0;
    var completedDenominator = 0;
    var missedDays = 0;

    var weekStart = firstWeekStart;
    while (!weekStart.isAfter(lastWeekStart)) {
      final weekEnd = weekStart.add(const Duration(days: 6));
      final effectiveStart = weekStart.isBefore(start) ? start : weekStart;
      final effectiveEnd =
          weekEnd.isAfter(referenceDate) ? referenceDate : weekEnd;

      final availableDaysInFirstWeek = weekEnd.difference(effectiveStart).inDays + 1;
      final weekTarget = weekStart.isBefore(start)
          ? min(weeklyTarget, max(1, availableDaysInFirstWeek))
          : weeklyTarget;

      var doneInWeek = 0;
      var day = effectiveStart;
      while (!day.isAfter(effectiveEnd)) {
        if (completedDates.contains(formatDate(day))) {
          doneInWeek++;
        }
        day = day.add(const Duration(days: 1));
      }

      totalCompleted += doneInWeek;
      totalScheduledTargets += weekTarget;

      final isPastWeek = weekEnd.isBefore(referenceDate);
      if (isPastWeek) {
        completedDenominator += weekTarget;
        if (doneInWeek >= weekTarget) {
          runningStreak++;
          if (runningStreak > longestStreak) {
            longestStreak = runningStreak;
          }
        } else {
          missedDays += (weekTarget - doneInWeek);
          runningStreak = 0;
        }
      } else {
        // Current in-progress week: count toward denominator if target met or
        // based on completions already recorded so far.
        completedDenominator +=
            doneInWeek >= weekTarget ? weekTarget : max(weekTarget, doneInWeek);
        if (doneInWeek >= weekTarget) {
          runningStreak++;
          if (runningStreak > longestStreak) {
            longestStreak = runningStreak;
          }
        }
      }

      weekStart = weekStart.add(const Duration(days: 7));
    }

    final percentage = completedDenominator <= 0
        ? 0.0
        : min(100.0, (totalCompleted / completedDenominator) * 100.0);

    return HabitStatistics(
      habitId: habit.id ?? 0,
      currentStreak: runningStreak,
      longestStreak: longestStreak,
      totalCompletedDays: totalCompleted,
      totalScheduledDays: totalScheduledTargets,
      missedDays: missedDays,
      completionPercentage: double.parse(percentage.toStringAsFixed(1)),
      recentCompletions: recentCompletions,
    );
  }

  /// Counts completions for a habit inside [rangeStart..rangeEnd] inclusive.
  static int countCompletionsInRange(
    List<HabitCompletion> completions,
    DateTime rangeStart,
    DateTime rangeEnd,
  ) {
    final startKey = formatDate(rangeStart);
    final endKey = formatDate(rangeEnd);
    return completions
        .where(
          (c) =>
              c.isCompleted &&
              c.completedDate.compareTo(startKey) >= 0 &&
              c.completedDate.compareTo(endKey) <= 0,
        )
        .length;
  }

  /// Counts scheduled target occurrences for [habit] in [rangeStart..rangeEnd].
  static int countScheduledInRange(
    Habit habit,
    DateTime rangeStart,
    DateTime rangeEnd,
  ) {
    final habitStart = parseDate(habit.startDate);
    final effectiveStart = rangeStart.isBefore(habitStart) ? habitStart : rangeStart;
    if (effectiveStart.isAfter(rangeEnd)) return 0;

    if (habit.frequencyType == 'weekly' ||
        habit.frequencyType == 'custom_weekly') {
      final weeklyTarget = effectiveWeeklyTarget(habit);
      var total = 0;
      var weekStart = startOfIsoWeek(effectiveStart);
      final lastWeekStart = startOfIsoWeek(rangeEnd);
      while (!weekStart.isAfter(lastWeekStart)) {
        final weekEnd = weekStart.add(const Duration(days: 6));
        final wStart = weekStart.isBefore(effectiveStart) ? effectiveStart : weekStart;
        final wEnd = weekEnd.isAfter(rangeEnd) ? rangeEnd : weekEnd;
        final span = wEnd.difference(wStart).inDays + 1;
        total += min(weeklyTarget, max(1, span));
        weekStart = weekStart.add(const Duration(days: 7));
      }
      return total;
    }

    var count = 0;
    var cursor = effectiveStart;
    while (!cursor.isAfter(rangeEnd)) {
      if (isScheduledOnDate(habit, cursor)) {
        count++;
      }
      cursor = cursor.add(const Duration(days: 1));
    }
    return count;
  }
}
